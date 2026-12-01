Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149865;
	b=snMkKiX0IYnzP79P70Ci16rYYtem9iIs/bpISmWxdj4Xf1ym3lZp7JcmMkAINBH9qw+V
	 ER9XA5156fpJyy5GX4N/nzLrx8hSL8DO50+zMRZ5FOxHh5Gxmf/DCVnqzsAd28XmTzdA2
	 GPHS7GlMxlbrC2A8D+cH5RRBnSUqo63RVfb/FbCBrMcXDkkrCmi39/M4cpkmWZgCcmgv4
	 uxNhL1XOibGxzyelagpzvrXo7gxgWjhDP92QVFr6+t1JDdeUDwrHOGYP51zpseMlyBeQn
	 SPS+zvN4gje35soU3m8qJ5X+6wqGqNvl612PBmHlQmGcKb7VyyVwioEOqaXKm6MQ5FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149865;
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
	bh=jpzdNec9iZj/k9N3Q9anUrQ7+0zAFJVTZyMzlb1vTfQ=;
	b=l990Zx/RfIGhvkCIBLFcjjOyBTZ/E1dTNmSNcgN0KLWjPS02ZlUkA+mnl9hRO/cb/6OC
	 dCmOc+VyIj2sA+vL7KCTIYTQ+8SREyfzVinbYGsDSjtU3cApqY2zX8i7MKCAb/FhQofCv
	 IurcsLiO9rhCCs4XgxyB1hqmfHx3dmtpd/MK0cD6NxXr0Lc08eIUGEvpE19bPIg/8+qPH
	 YYio0UzUtWBvujvmiyz5kGrLXnl33RXPyj3eeH5OAcr9Q4JbV9Y0Y3kGESKJznzibEA4A
	 DgnlU22VXHCzUjgARRy6Gzx3zqxx5jRXLKkNp2zrrjoiNMwGNFnnh7Fu+l6xsoeJ0cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Vq2YD0kx;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=dMaAmek6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0819F606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0819F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Vq2YD0kx;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=dMaAmek6
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1DA3P13814248;
	Tue, 1 Dec 2026 22:29:59 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=jpzdNec9iZj/k9N3Q9anUrQ7+0zAFJVTZyMzlb1vTfQ=; b=Vq2YD0k
	xFwOab0vfoF3/8DC/+NpajLkV/HZmq/tiX196Dn4TzPTjhigz7jTCjw2wfvDWW1b
	nhzHs5n5A+IDlMSTMBarm0/muJjZmHvURJJNczpYdJz318deLooiOBTtv+KXE+1/
	M4IkQySZR0LbFbRD7JE08/6vMztKIERRt/BgHLf/pieS4Q56Ry3R2dW4PmfIuQP4
	DPPMwZLr+S20Ua6hZZEw7dX+sEfwyqZjz413zxSshge4M3LiC0ZbJamzC90iCgH/
	TAw8y1lnyT4rF1ZX6kdOaY6d0vqABVJAsW/F65FX+CtLwTuvPJLGHAOzMyNwPGtA
	S+oskbF8MBCP48w==
Received: from dxzp273cu001.outbound.protection.outlook.com (mail-uaenorthazon11021139.outbound.protection.outlook.com [40.107.54.139])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p623ng-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 22:29:59 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wh869nEBkQRwK/mvOTUF/CteUPsJiHtHycAKVGJ6CSgd/H+HzttkpKOPmgdb+145Uln/REtbnrgKKcL/GXD7lM6wen40F9SvH7Oyy2ro7iSA1C7/n3gXOG7mq3CuSosFl+GnCBD5zvvsTCmAHoR3RS9ryRv8UfuAZuZAxZ0hI6shp89QyZcoDu9A16FuDD0zOz1P3V+fUBKvNjvr00ms9ifgi3JrXaU4jXbTgmTXCgFKgw78Gq2EsWyRFXYF4HEMTgrbZjSHAXjS9P39DjqcTNPwwteP/QID7dO2YSkC0+nIib5Zg359+kWMKx5+yAn7rDehc4JBbwTn/sgCkySp7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jpzdNec9iZj/k9N3Q9anUrQ7+0zAFJVTZyMzlb1vTfQ=;
 b=F6/r6bC4GYRoKsPavJ8p1cUbvxqur4RFW/ViRQ0KJlPtR3zA5LSBUbCsiPdj87q6/4vB5kWFxFfGWpZmGAYp1EhjaZa+l1CqZFJTUK+Ck/Bml0b/bgUGrHeLOsmsZAHFwtLrimkp8eZ0i4qcZllw7xD4P0O0qfiA5PV2fXa3CkHSQb3bSDALvju3lYBsJOMJwGS2zZ0FErSbSH1u8clUg6QkpbiQ6Ug1hCbgjckhTLL6Lm1qGqOx9zYfrUf0CzhGrX63eick8KZennY4XcKH/fztG1s9LVjKU4Xea5qO1xwkrTvP1Fb9Ru8IHwBzaQoHYUAhddjPtpd3UiSPNarw0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jpzdNec9iZj/k9N3Q9anUrQ7+0zAFJVTZyMzlb1vTfQ=;
 b=dMaAmek6mUGbUqQqVpIPvwEtUi354wHZie+54c073bnyEc4NIm0h35fPEzs+0MkF2qH1laqDWoi+fcgX3GKfR8Wdxhkky2S//xO1hSstsj6yGK3rXlyva74S91osLOdWCyFG95fNeWKJhHKoZjNjK5wDo1tLrqdpwKqjl4MRSKE=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 AU1P273MB2381.AREP273.PROD.OUTLOOK.COM (2603:1086:200:6a::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 18:29:56 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:29:56 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Hartley Sweeten
	<hsweeten@visionengravers.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David
 S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Guenter Roeck
	<linux@roeck-us.net>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Linus
 Walleij <linusw@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Jeff
 Garzik <jeff@garzik.org>,
        Lennert Buytenhek <buytenh@wantstofly.org>,
        Andy
 Shevchenko <andriy.shevchenko@linux.intel.com>,
        Vinod Koul
	<vkoul@kernel.org>,
        Nikita Shubin <nikita.shubin@maquefel.me>,
        Arnd Bergmann
	<arnd@arndb.de>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: cirrus: ep93xx: fix the probe error path
Thread-Topic: [PATCH net] net: cirrus: ep93xx: fix the probe error path
Thread-Index: AQHdgR44kpNsG03UsEWLJBTTY4SJb7dHOuyAgAFGsgA=
Date: Tue, 1 Dec 2026 18:29:56 +0000
Message-ID: <8BE67FBF-39D1-4FAC-B1EB-8AF54600007B@mbzuai.ac.ae>
References: <20261201-s2p-v04-v1-1-23946f9466c9@mbzuai.ac.ae>
 <179607962393.3305.12357014413037826943@kernel.org>
In-Reply-To: <179607962393.3305.12357014413037826943@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|AU1P273MB2381:EE_
x-ms-office365-filtering-correlation-id: 8b2ec070-bce7-439c-8e42-08df4fd91978
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|366016|1800799024|23010399003|10070799003|7416014|376014|38070700021|22082099003|10067099003|56012099006|261026140227099003|261026130827099003|261026121527099003|261102123227099003|261021135927099003|261021121427099003|261021130227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261022115727099003|261022113327099003|18002099003|5023799004|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 C1b5an9na7OMccvh9/O0KdbF187G/OfbymHYhdt5WqaqcEZIdZ9zUkMOrrONQWcX4THG5/GBv7bkoMP94kTsn8X6JBPAEafkQsnGxkNAE0l+frbCSDUC67D1HLiXOlg+sGVdDLHCd7cdbBdEFyhmxt5cTcU3rBCInperqd1W4wYPiipi0CE8xvLGt+N4yU7mmfHRgqPejDWTPYIxlFH3Hw5DiCA78+OxPtK82hZRyjLVlO5RTw+ndZHcMBOR0pmQKoDxfKdoK8/xUUIOINJ6oOopmwFzmKVXoJoyaQOi+xHmNoA7rpRjVEP4q2vXIg5mTN6mb2vWqNH3PutPGO9t2BOSSfzcwNneQLudfRxBddja7/8wjim3fosRNhfm4LdHwze/BjeUU0RRnnfpODhvavyxwyT1y2ellXi1BQVQ6iLlbJtKllQYqMXH7oHbK0R0LkxkzufTYZxpveE2fGZZbaq69Cl7DHMfsINgF9t+/agCRz7Q1GztM7Pff3ZVT0cAI2ytd9MUfHkjD7r/6KdWzXIOe37f31ugfi6RaRTit+KMi+pEimFOfe584e6fwxHMzxt3k0nsQqY1bLFqD4yQSQPFBojv3/n8PZWbAs+aF4bywPOPTv4lQVvMqIeo5FP7ADjmu1lJ7w+IP8LRw2/xADua8D7ZRncwHoj39swy6sk/ZaYjBXK/O/DE3NRqid6yLAvHXEqO0oJMSvQ2BukbDazgiC6fJt2+UHyMTSLUis4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(366016)(1800799024)(23010399003)(10070799003)(7416014)(376014)(38070700021)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026130827099003)(261026121527099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021130227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261022115727099003)(261022113327099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?2zr/sCDP1Zsylh2r1wa9W6v48wqYRfi0oQtjWoCCrb3FiaFHLIVVXo9LFmbo?=
 =?us-ascii?Q?PGYun3pTG297nQJmxRhwR+XRFh784Vq1mCILbxNHGOKHh3qjvSKDWjTsroXl?=
 =?us-ascii?Q?bG9/KXkDEXQd0Cx+10lPiV0wljjuQRIVNuBwTbZj806tiGlzxbmRmCB02Cib?=
 =?us-ascii?Q?x5gpjSw5abBSy17wVpKtdgIE6VlsCr5msqOxHHxcqENGFmYV+B4j5Pl5Eyf+?=
 =?us-ascii?Q?jWwnB8bit0Q5152MPbn7EK1tzX1Ajq20ZvP0okS8T9ODiE6HwU/72qCxqVWL?=
 =?us-ascii?Q?6B8sftGdnVicP3pgy2ybdwMF1XBK3qB5jyDd2VtBaeU+RK6VDQDTZ9i362Wj?=
 =?us-ascii?Q?Hmtvo52PkyXV+5FDvvgi9g9ddBoma96BruEvefx6ILTsFTqvXuxPa8r7+Nyy?=
 =?us-ascii?Q?24HDZKrmnZ9VY48/InIUI4vBTGIp12AO0dFhSxB2dPJqZUdkTZhhN7ZDOQey?=
 =?us-ascii?Q?SX/x7v1jlcXfToom5vWnpp4uAbCqnK7C3t0+yfLYaEJonNcWdAj2TWMvICSl?=
 =?us-ascii?Q?cD8jkdjQPGZ+dd6EAJ82i0AwwzReJVzWBK59YPWN9SYhgO83pggPB7Jqnnaz?=
 =?us-ascii?Q?yXer9R1KdF6cKO+69KyDfrg2D0AXzCGAxl8xjIR7cf2wf5M+Lnrs8GQPNRwg?=
 =?us-ascii?Q?Rws4i7b8Co47nyv2zZrmg97F9nKDBFqF89QV/Q4m8BtRFIe3dbRjpcr9yoEd?=
 =?us-ascii?Q?HvSHs2mh9u7vNqwVd1ppotk2u5OObQxECI0DgxRuwXdv0o1SrcaAgv7FZXlc?=
 =?us-ascii?Q?Wvt7NWDT5VBrwQmoz6gfFw5aaBgZnUtZQNI1OA68BqEa4SwDFrzwxGWBlhn6?=
 =?us-ascii?Q?KnfnLJU/7xYF7tYNIq8MfZFr3Kpw6r5byZ7jSEg83QTLlzFByFQQDJCHh2+H?=
 =?us-ascii?Q?enbQ6QHP97nmFGxcvUfLci87iw7mX0wEZ309JHbdxPxsSAE6jjZvlM1XX8+5?=
 =?us-ascii?Q?OgbcYGs6RjA27m+EkTK6q4g8fp1qcrDakbaG6XHni3HsMe1JKKA7bYixkcEX?=
 =?us-ascii?Q?6jB/bgjYPi2jxWJBT1VHBmCcsY7Aldwei1JuO/5rHAVU1jTInyMrxumRpk7T?=
 =?us-ascii?Q?edgeL9QHh0oRvUo5FBMX31bqA/Drr+7PbUMABHJQHo3GnOkdOGK/1W3G4AHU?=
 =?us-ascii?Q?A+a1BZFnqyGuJB4u6AOT84/Xr0TiJiEPuc+tGf0uS4wxeMQmHCVT/PU7igBY?=
 =?us-ascii?Q?EaGpnHsWtUKozkOiKVVMFaBmcSgFqMJPaTsfTFxsAW3KZV24c8caLuILTz4j?=
 =?us-ascii?Q?o0PBrFMZaHNqYNce5la2jOTkkLlbEekChmfa2PhU4QwIK7weyAW3DqrFXm+a?=
 =?us-ascii?Q?mFF3C4hHymNF0rApPJSP7nlovBlTIU3hMiEZ9y46CgJ/+KkqeLVOtT/hiOLi?=
 =?us-ascii?Q?oKpdXk668IbVji8+cGhLad7x4pDoz+oQYZdJiP5763fiden0IOaaW3NhNMH/?=
 =?us-ascii?Q?gXD5saXKDCAAzEHxjJLHYv5leV2KS3gmR2Dy0GQEQB0VTyaAoqdjMQqdg6O8?=
 =?us-ascii?Q?BzMxXThDBHig/pcMZYa9H6uy1Ub8rhmL3zyJJ//zfYDULlVv6ZiZIix4HsF7?=
 =?us-ascii?Q?0we6I85ry95R20PoCuolvt42MysUJ5NSccnLvkzJD1XJzhTzDzs+ECtDTa0X?=
 =?us-ascii?Q?MrxX+aYJ7NskhDhhX+Tzj3+v8My3HLzyhPKXld59CjRXhCDju/LdeEm6bU+g?=
 =?us-ascii?Q?pjEbQyazezbNTcnUw0CtUHRA1FgZWBQFuiQR5SuaVuhKvSZmnmVjky/JfgYZ?=
 =?us-ascii?Q?sNCypmnK579TZMks2Sty4y6gd3404UKfKvnro3o8UTMdiBaNRG578/k/dzoo?=
x-ms-exchange-antispam-messagedata-1: QI+IrJzxe4zjIjSM009KkfmbmFp4o8GYcL8=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <8DB3B34304CEDC49AA8C4F79D8761621@AREP273.PROD.OUTLOOK.COM>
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
	ZOU/Gl6DQLvlJpOnsvvSaXyv5URVx0UWTWSR66DRs6DmYrQ1GQlfHDTMbl/coCo0MLAJOM7y5ww8H+XGYc2egZwA1kqcNa/2mMDqiBNMNhg24LiiQmy8GKsvoEVWlQLfVFxCsQMWTpDd+ZQJYUbGmXev9VXvKFrxjDdDdrOqTC/K9cKzv3qCUo9zdaBgxfryOMtDeB0zg3gMtlT0mZmUaVpfaHtg4L0PgfG1tOZ4wOAWgeUOK3rHtshPg9n6oJQ/O8ksyT/BmtyVPi56feP4naYyOsLBE/RLuTyhoFlcShbZO+ODirM0QEF+jkVMD5GgXAqZ8rwKoeAwecX9QvhcYA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	1S/0t8DnpILSqlvinnsdzU22Oti7sLjeZ2B4/6znFtc/FpHovPGGMf8O353UOpqiVOoSePvzvFnGlIYSXfnOEat5uQ+YK1AHO/6MywcsxcR2EYg6Yu+lE/dhU/yhDF4omEg1YGllzd40xQaJco3VrGd/1ofqFol9bGSV+M5Q6P8aX/3PaqW+5oitxjabFmZihJ53sWRswEkMt7tzrAuAdSXtYde7j/6HlOkrkoWNa7wiay2HSiCtb3ejNThS0ZQM4pbSjJb3Yal8WRfd9TYpoC+lmIk7X1aQJk91G1rANvQrvd56zKVK3QcN+ndtzXzurpVqrBKTEVVlRzISzZcjtvpJUwLGZ0a5EBz7U6u9NP7SS3a8tH3DigYUofcX46oLy3bRPhEZbIA7Wt1OsdoXX5HeimrhIhhAPSChY501sSlCrh9PbauOY1L5aMnSOb+egyHusS0YkxtC8aUZN42q/h5kGsqM6dBXMD/9TSSKcbcYG/y7/PDNpKysVzcxGW2WIqqi1AYUUkkHiwQIVXRfQM8ibXzJ5WO+3Ym2S6bNDOF/ptKTpib4+CvcPX26uSba0NX9GNz0mIu2SRvUg9m8cWA2/QaIK74p60Q+ShQ1BvlowyZoWVZtIpDA3Y+hjEyb
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b2ec070-bce7-439c-8e42-08df4fd91978
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:29:56.3430
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IBaflNPz/GbMWHXeQTIpD7seLC/DvSp+6Z7+iNlap7cimzi0fGwRY7U0y2qx5vEX3V9MZ0vzaQCr41J24GuwRadCGvv2OnLKlbazPfN1Rbs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU1P273MB2381
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX237j5ovNmURa
 F4v9sUhNUE0HicbKRRvVXrc7yngMcqtkQD2O3BwoLOnSuljRg7vRb1Le+AO+4WUka4YFS+cdUD0
 h9pPSBjqW5IIj9/H40feyhdyQwA2uUw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX6zf9DiRU2Dh2
 h9bzCJcqE51MzijPQE4pzHD4LHiQXfdRXT/LQv9czi2T59+opOq4v91Qk2EA7RaLynAH8+CgAde
 Lc3e8K7lzXeJK6f4fa49ACafkrTdi0xQh5ot70A57VWA2tDshMTocsvl/vvWJsTsSB4txlMF7XI
 DYYkTYYZES3MnwVwHTObttvQZ7CgeZy63nfnPmidOlnI9XjCyV2Tpy+ofyb98VVTXoHydxKNpNP
 KDcsLVXEiP5NEeMHz8W+glaFQ0HL05fFghyodBYl6nLWSa9iljz5jS6QkzJaEDofcC5Zq5uN2xL
 gNj9YkNcBfWbypCNCPiP1cjh+fNdh3kM/+xF69I7REL9NyU0s9GNYti7gAJEHPfYOBWLGALxNsc
 v92XJQNn+LWfO3AJbLBsYlXkKhD0sko3XoLkbN1bnBPqyqeHuACt7+T8JLIIYqha+U5P/ll/iq+
 1N4G7wnGHYx7TnZDo2A==
X-Proofpoint-ORIG-GUID: 6C2AFgtCyOFaSf-nkalYYHYY2dl1AW8M
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0f1227 cx=c_pps
 a=NNuQUtOH2659xEIN2lbb9Q==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=wfrYX8O7EWgUh0Dss7UA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: 6C2AFgtCyOFaSf-nkalYYHYY2dl1AW8M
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
error paths: the
early returns after the ioremap do not unmap the registers, and
ep93xx_eth_remove() unregisters a net_device that was never registered.

> - What hardware the change was tested on.

The change was not tested on real hardware. It is compile-tested only
(x86_64 allmodconfig with COMPILE_TEST).

Thanks,
Arina


> On 1 Dec 2026, at 03:00, netdev-bot+sinfo@kernel.org wrote:
>=20
> Notice: This email originated from outside MBZUAI.
> Please exercise caution before clicking links, opening attachments, or sh=
aring sensitive information.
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

