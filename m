Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149954;
	b=qm841+HXJ/O4Xr7DKJe+8Vhsp7d3mlXxD1pzLX0HPjgqEmO1Y8IyCfzWsG8EbT0MUHqf
	 KppqvAvo64uaA9J9a3Nnsib2rJXeWM6DdWVvaEAGP+SPvhJgpZmmPuLzEs/DU61P9VN95
	 0PkzO138QkQxqYptWM1l+Gl4B+yZC3e6KJvsxD3xT+sOkABzjfKTznYzo3G7Fw8n6ADiV
	 fk21U5IVzTV2DvdrN/2esflEw3QRmQWU2+Cbj89j9R6pQcMNVai3jTXyXMU7Cx9pUEiLy
	 pk4mOYeZTfqJHn9MMGw1NXn1cT8KynTZ3ruxWH37AwGytIoudUe1SS9ejIGcH6rwDsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149954;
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
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spy2YTa9qez5xCEwN5mZpYe9Br0qC6PYdN5ndhVcrsQ=;
	b=KxB7XetwOpJ1J0BYEd0isG58WopvsRq4QjZNlVAMc8ROM6jod+vIp6pAvoAJWeAz275T
	 BtYlwYS/daaLgvjVggfnr5Ipn7URfPPjy0CGww29srDhflCLyccaULgiXgJ8GVo3YOqWD
	 heSmwR1da3/moypQBNS1sXYTothvrVGe2C4DDZhA7Vwiz2dT+pSVV251k2zf+ZC5w9dHJ
	 adaLM6xcVcr39s5UqLo8Yj1D141DRZlwH5ET9s+uW/0p39wcq/8Or4GftJccQi5i3Fm+h
	 t30Ie8+YwNe+Vqwn1lC1pKSQ17k9qvZIPuFCeukoH4fwvOGp7snxAv8IGmx8pLiAf9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=iWCIeuoY;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=ym387I6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C209606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 18:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C209606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=iWCIeuoY;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=ym387I6+
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1H9p4a062704;
	Tue, 1 Dec 2026 22:31:13 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=spy2YTa9qez5xCEwN5mZpYe9Br0qC6PYdN5ndhVcrsQ=; b=iWCIeuo
	YatC8G5cDEOQVGy5HTruzsqcnLoLWrFxrwJBEzh4Qc9jr2Xx/drKvL7v+F63vXT4
	E3WZBid8smRchiTrh8JXofoaXGNiyA1lOWfQuB29FuoOBCkryhCpM+cE+ddRis1A
	zzmPBnFijjSKsmxVLv3k7RcHDCLerYnlmGfSWwrVv0Ss87AM1QWdAmKdp3xpymy4
	8pLA7StJ5AyYTNDPd3cqDRQTHTLadXpuGk085ptthjJNNFaj+F03e2mzhBWR0RiD
	IMah7ArVNaEpegH1qM3hyhNTjwa7tnoLGg72wzLZDxkXgpejPacdnhQZ6fpko72I
	s8T1WrINl2ppoVw==
Received: from dx1p273cu004.outbound.protection.outlook.com (mail-uaenorthazon11020133.outbound.protection.outlook.com [52.101.224.133])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p623p7-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 22:31:13 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hk4hiu9q/c32AiPGFMtAwQMGLyQ8sW8V+8OCu0ZEthw4LvDPuK3yWNSFOQqQmYMHQWL+5tUJcDVSnom4C64TXZFbrqwc7I2Rz6Msma2sDSfmLAD0/ecj6zV+UXY1p7TqDDSEXWv5ymoRniEJc8qPiy+DG0vYXviio2hxeoDunLg8a8jL66Llnpj2jSGjZgC8AemY87nhEjrP+MpfjUfX0fxGHLT1zl+7XypU8fHQ/2KiAoDiPh5WQXTNAuVK3DjemYzHeLl7CWgPoGYhV2CBgkAQJg3n1V7iPrCNozmhJdz4Q9QFVKQqwZJV3GgwsAmtwmawguefJbpaTBm8/4xRAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=spy2YTa9qez5xCEwN5mZpYe9Br0qC6PYdN5ndhVcrsQ=;
 b=n/4u0H3qqC8KSU0iAJppIDO67UHalSkJDfYZ01yNle4+6WejWHGqcSyXtfIVd6Ah+A9a/5WOEVNzQmy6jnLjywVsru3eA1GtSAYUIVQs12Yb3IuWnBw58qyTP9iCn5NNnkDsS6ohVkGuE26vSaNIjL1sJiyAGqO8MxpYPPPJBkl5VAy0KQo0OKdwnEDaoLej1oCKf5vrz3YV1yVYmMvtsSB565BEdjzQY12XnN9uueYbWzls2UcAVIQ6VCGAcNM3Gs9zYRh/Qnak+yaEz3Y1kEJFmpnkQi1Khq1jOqrmN2W1sYEswPkYTlj1pFOHGEf3rYHQIq9UZLJRULRHduK/bA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=spy2YTa9qez5xCEwN5mZpYe9Br0qC6PYdN5ndhVcrsQ=;
 b=ym387I6+DpjjV3EF1hy831/QHL6IcESFBnaJp0TaelIbIh8BsIxO7LiQ7ZeTD0fvrDEtHmonR3zopvpvOdeMSMddrvjMP5Ftgc27vAHBg1b/Rmwypa8fE+SFFgsrdI09duC9ngyb2VU3DXu7amLOTW81oni/aL62LE57xZBr+BA=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 AU1P273MB2381.AREP273.PROD.OUTLOOK.COM (2603:1086:200:6a::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 18:31:10 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:31:10 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        Chandrashekar Devegowda
	<chandrashekar.devegowda@intel.com>,
        Liu Haijun <haijun.liu@mediatek.com>,
        Ricardo Martinez <ricardo.martinez@linux.intel.com>,
        Loic Poulain
	<loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Philipp Stanner <pstanner@redhat.com>,
        =?iso-8859-2?Q?Krzysztof_Wilczy=F1ski?= <kwilczynski@kernel.org>,
        Bjorn
 Helgaas <bhelgaas@google.com>,
        "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
Thread-Topic: [PATCH net] net: wwan: t7xx: Do not call pcim_enable_device() on
 every reinit
Thread-Index: AQHdgR4YYQkdnamIGk2Dvq/U6FW1hLdHOuOAgAFG9AA=
Date: Tue, 1 Dec 2026 18:31:10 +0000
Message-ID: <143D2AF7-7618-46B9-B1C2-87BE1324358C@mbzuai.ac.ae>
References: <20261201-s2p-d64-v1-1-c9147b2eedb0@mbzuai.ac.ae>
 <179607961557.3305.12217537615982387457@kernel.org>
In-Reply-To: <179607961557.3305.12217537615982387457@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|AU1P273MB2381:EE_
x-ms-office365-filtering-correlation-id: 53036389-feb1-479c-1c47-08df4fd94567
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|786006|10070799003|366016|1800799024|23010399003|4143699003|11063799006|5023799004|6133799003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261021130227099003|261026140227099003|261026130827099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|261022113327099003|261022115727099003|38070700021|22082099003;
x-microsoft-antispam-message-info:
 2pxi6C8Tyn3wcyflAWiCQ0N0xuAKGZnCic56X0tv0x7NWzv5aBWUXLyKv3Epmrsb6SkfTSwxoQDuayo1zypJaDwy44SjDhNZGP5uUZCK6tqlXAyiaX9sc4w2zAnH9DJeah+hfnnADesr2cGbUmpscPfGxIJBr6ZypaLiWQ53LIa30W+wt95/DpiGgqEN3/JkdlxjZgiUP9KZMSJswZRM47MkTZndgMPqxNCPXl8Lq2kOgcChFe4+VfvB0B6eGwX7CPECD2Tj3QIpyZIFblioOfg9SYgqnkkdQulLhoxEuNTEmsXdaYzO8gxlQhJeFqPnMqX8PgewzEkB6dF2M3sqWk1tWmz6AlBdC3dNWDIgALPOfHrkb0mknDvljdIG2g8OVcAcMwYrk0nuuSLQMUChqRt7hpnR7dXr0K3cF3lE5JyrZ385lPormm4bF+kpfbmA5UUAzVv2ZuV93f/RR3CzSLyoJCCaRqRCkROZMO2WFyC17Gdfz/cZw+ZMo88yvcV28WjJ2gnJy+Whov7NAyI7QPQUreIN9gvo/Pts/6Lixb5rrFnqEjsfrdkuAgc9yRiiLw1cw/uQ7nbyvjT+ZITVM4eeNekWgNKRcSS9QfWRPwrKNX9w3Qssc8DG/UDi6qCl9lmjuvHIbq+rtHYUnOGHjfT/euAo7B/eM1gTjwN95fAN2DCPHy9+IGvrvqfylLuBaDHI5PalN1e5140M38oX+HcxRKpghD/yvA2reGB3R3A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(786006)(10070799003)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(5023799004)(6133799003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021130227099003)(261026140227099003)(261026130827099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022113327099003)(261022115727099003)(38070700021)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?Qz/MmeX2+Fe6e8XlPCrzqouvQdIpPLbQeKsDgBqhz8FsuJIW/RifNdmIv9?=
 =?iso-8859-2?Q?ACsOdoAKFL8w/1uczyKtuoF77xJgpIFFX4OV+XCD6m9rMYyrOafqhdfI/j?=
 =?iso-8859-2?Q?FpHlvucOaHg+yMBXzoqjFcucWclUXZAFblcRxkE2l9TaA4ggtf0AFqgt9L?=
 =?iso-8859-2?Q?0JOSGLVRTKM5VyAOajUSfd23FsyxBdY/AeqvFQ8/CbzhdPI72G8YVTMdfZ?=
 =?iso-8859-2?Q?lpRDuGJw656JVkrGf9H6gpBVCxh14Qe29X0+N1FFzVkap4dEicbCg+yiem?=
 =?iso-8859-2?Q?bpYYI30JLJFGTM5Fyx4lF0ITCswQuaF5rv1HJzLf38Mq87ep0M9+6lV93E?=
 =?iso-8859-2?Q?RAqffWe/pXDxo1/IykPKBaBVu0Cafbicu1vFL6F2sWHswhsdW7wO871E4s?=
 =?iso-8859-2?Q?2nls0tdC+yePDG4Y1vsaHP5XHEkG16EORC51WVw9KIoTG7jMZbokL7DTX3?=
 =?iso-8859-2?Q?fF00sWj9i7Yqx0aOezXgGSe8geNTcMz8J0c9Hg7s5iP+9OZwsUqcU7mVMS?=
 =?iso-8859-2?Q?xGTeIan3tXXZ+sH9OouQsL+gXy/BthJtunVdIyAo6LZdobmWhoyur/sX0c?=
 =?iso-8859-2?Q?BRkKsDpxrbbpid/+qj8Dd9v7DUv1kASku3WaAMIBNBDCoH8bl+lmAvifYc?=
 =?iso-8859-2?Q?oNxXs0TifMQ4QA98umdWq8oO4wmB8WtieyHVbAgRmfTQbl9JmlvIgFfwFB?=
 =?iso-8859-2?Q?KyNj4f6thiSGr2uv+HX1JYmZqIuWQAP458ipA02dtbnHQgp1xAa71qbcF6?=
 =?iso-8859-2?Q?NfF9wUT3FOVCdMn/d+8gDDJbTxt+IPueOwnlhldjkfjJ4EDyoW3EolYEsd?=
 =?iso-8859-2?Q?ifNYSIo5hIclV5VEgzCJE+HQDFRsfX2f2VUP0pzviF7HjEbQ2008Bhot+X?=
 =?iso-8859-2?Q?oRPH3sjg/0/nN6BHu5F5y0jOQxYjUnR6A4E91ZOLaCRMrd2n6MXMNKWZcy?=
 =?iso-8859-2?Q?4W2UzbUTV4FACvqOnYTpMhKdejgjV/aRNhugM/RrX5g1Pc2lJkq/9KBFTZ?=
 =?iso-8859-2?Q?6lprTScKix2ON68hmDa7anSDD1d8tLNva6nwzN1AMXDF6QYx+XnXillWOX?=
 =?iso-8859-2?Q?arIMSmQJuzA+sNETfPovFAdGDjGTWPCKYbsF2UBvd3fovD9eTrkC2KK4dP?=
 =?iso-8859-2?Q?xQpHEEWzZ3icPBBmzrBwXCJnMCz5+uP3H+JvwxC5i5zZg1OuMQRHBlrKK7?=
 =?iso-8859-2?Q?tYEchfLd2g2xmXmwgolye7weXsRdlHVTiMC3Js0DyDlSh3JPzdnAvflnMt?=
 =?iso-8859-2?Q?LrStQpNjSaK3LLhuZjlE1byPWIiMLBz/CxWJd2xmDLRv9KvRVISlORYckI?=
 =?iso-8859-2?Q?0tLTd3ekc4nW+ptHNhBZHEU6dIRCSEz6cNdl6fAPxNa0llT76/DSh/Ods2?=
 =?iso-8859-2?Q?C8AAr5aXKI4iyF7LfYDyAF9yvwtGoNe1CPeWqEtu752fIcQ3A6uQXlF/8t?=
 =?iso-8859-2?Q?97qWopZ6Q/edeYtGJyh7x9ygFavFapHZnVnWqh4egr5+YqFJCJP9jR3Y1w?=
 =?iso-8859-2?Q?2cmOKVEFghWz5ai/q9pAxHK/FKCzEgg6JnjSaQOaxUcYpTqlPmUqtiUKmy?=
 =?iso-8859-2?Q?bKrqlBHSekGtcXb1QyhwBVZWwlppvKf4VWm27ias99C75BnrrNCy8QO3HV?=
 =?iso-8859-2?Q?bKO0MHIgOEA71ZTN9iGM8j9oHRgps/NG2Wn1JkfucaydRixKbnvTGSiOGM?=
 =?iso-8859-2?Q?SF+SxfvSi+ZXR4OPInRL2R5bZxsdzAqCECaaVlltwJZ1gohCLkoO9fMWlw?=
 =?iso-8859-2?Q?tvIeLBzaqrTzAevR6T9pCxxFbMx4B1gHAWKyYKj0uc9yanU+yd6Lz19vhW?=
 =?iso-8859-2?Q?JDc5k96FsvW9FsijlyBlNkce0cAjS4WIt2a6w7CkPauFNnL2RmQq/F8WZm?=
 =?iso-8859-2?Q?D4?=
x-ms-exchange-antispam-messagedata-1: C6as6JH+8MwlgpYUIJEXEKKQQqbynN68ZCs=
Content-Type: text/plain; charset="iso-8859-2"
Content-ID: <B9C097F93DECD945A57B5793FD5DD94E@AREP273.PROD.OUTLOOK.COM>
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
	kyUDj6l2zZMgXjmtzZAbvi2xoMwwHMkxnmQ45GYRoaOMeaWpMR2NStp9IzIJJXuDGdRtaBjYZk0BwSWBJK/kmMGH9jCqEJwMiG6qqukUzrrBzIEX7Ah9k5oz4rh1L9+2Vr9PXiw5ktG0WUUJPCEzwxd8KbfkvAFSJvqZiGpGoP2YCol0gfRCxtsky4/5MGn9/Fz5qIIz53GwtIxd5ZwcSpXf8UrD9OruI5KExT0Ve8e+tphibpNZ0CB1vPb7zWy8fur0AAw1qBahxFGc3+ulCSz+kFRqH8/Z9L/EU9Qgyl9RvHYVPXxC2TcQc3uJkaRfLTRjMREhAcJrU5ozPGE2QA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ouvUJuiyViBF9iQRBsBbb3hWxtZbPF6ftxsbEBMTzBSvxUdjonTMGh7AcYdbvm4faXNSDcKat9BCGFT7/fHetxRRrOKmCFa9wO+yqbJsHPjLUyhcLskRxdE3laHqYIosUlQRtoT2h77SIuK/JOjhoP1+g0ioni8eBrqg36Wgr4RmHWshUpKDJ5X/QHvA7CHzqoePKqYTU7XYF0v89gqvKUCxeD5osiQ5M3QGHvWZ6+fgJOLEdOYCEbW55cKSDaBUDEwvUefanabhm4b8q95N7CxI11QBBjQxYTu1vkw/vuBeWa+sy7NPtYTljrkuJ0ETB3Zs8kRqOOlszK4u14uwmdCQYlq8cny/hrh793BZMyLlu9p9vJNx5HNXWmKwpwTIiweC8GZSqa0VKddyYvNngw/++IxbXb1K8yzMj7gUlCxiCzWzxPcrwdqdIkkLG38WeHbvQrSTNbBy0Cs/yghTBuP9+a9c8eMGG0x85YCCoI0purZYUR6F6MEu6c8v4+W/tH3U10mTI7L4XpBuK86vofnab0FB/ZaMBAwDCUmTzovqPbuT33ataJ819Nm1isAO9z0KwZDVx149R0ALBOwX/RqU94EGzvxUJSPF/6w5zJpm5sjNEdMuWupVbLFfY6qj
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 53036389-feb1-479c-1c47-08df4fd94567
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:31:10.0631
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: q0IAANg4zRbunlgAdM+wKoR4jvJsLYRd0LK/cxw4891pCUR7Zmz/3dkmdLdNU4H8hlvRxjkWqqiPPozZfEjpqWXbhVLPnrG3RsxUEdXVMpI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU1P273MB2381
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX9HYVmuzWVnvd
 YsOC9yiHawYcHVPixeZM7EFy0TBonM5+F9XcA4zxki9/Ao/9PO4xvo/AyxPBwH6CL6wSJ1Ym9qW
 7TYjJXybI390OV984UkeoQptr6f0dbg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MyBTYWx0ZWRfX6kY3V03MugIk
 TB9A5IeGPNYQ+7zW6BQHDcOpI9/E6RUMHCurtwPJR0bVuBqQxbFuh7eWRejibGjr/raRnHt4kQ3
 ou6C7FHLtrJwzxjSVSaDY+Rey+nwU7PKEHl2VlEjqC70x/WQzu/BRtA1JvZbHsJtqLVRdv4Kp+o
 aR5H4b1kA8ZdHfZjikzYnWvadW8kny1CTYA83vk005ijf4kzK7BGBPGMeJ74TciOEI9M4w4vGyA
 AMzbK08niIeFR+Uti8VZYxR3+VgdfuVibkboUXHIreEb3Da/ukQUHYNSU2M+avnLTpt+TgyepbT
 RIFZT8uJvHVXalrJZR4YgtDFFCMvi7sm9ZJe14Lpw2zYEgYOOjI4UJAleNMUAri2RZLHWkuxtwT
 mb0AMl3WBqbiIIirpZgNwa3YoJo5Zak254PWoglJpLUfvjY7SQ4d0hgmyML7z47/wlzOQCw7qyH
 v1Uw6kD1N6lRkVQdR4g==
X-Proofpoint-ORIG-GUID: 55vbIaucs4sSApHlsK_zJi1_fDEhP5al
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0f1271 cx=c_pps
 a=EWxcrURHiUGAS/Y3rblAIA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=RIRynDGJLK7qXg19:21 a=xqWC_Br6kY4A:10
 a=-CRmgG0JhlAA:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=CG_4ueNEfuzfKVZALy4A:9 a=jiObf9B0YAUA:10
X-Proofpoint-GUID: 55vbIaucs4sSApHlsK_zJi1_fDEhP5al
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 phishscore=0
 adultscore=0 impostorscore=0 spamscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010073

Hi,

> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by LLM and not proven at runtime).

It was not triggered at runtime. I found it statically with a check
derived from our formal specifications of kernel APIs (spec2patch), with
the help of an AI coding assistant (Claude). I then checked it by
reading the code: t7xx_pcie_reinit()
calls pcim_enable_device() on every resume from L2/L3 and every reprobe,
and since 77f79ac8de0f and f748a07a0b64 each call raises the enable
count and adds one more devres action. The change is compile-tested
only (x86_64 allmodconfig), not on real hardware.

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

