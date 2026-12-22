Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921962;
	b=t5uuHPC+L12pdysRxVFf+IP3G0tjcaG3BjlB6RNk6B+hPvWGfPgezU11ASiTbq0DSayW
	 fAZoHKKKihVB2utfi6OfeaYZ+G4oXSKWoH6Hsqm/eBnE6KdJBe+BbTqlbroG05KmgaQhl
	 z3p6rSaSr+D0n+FWRBqTJmbNf60aXRRuFPrpVgO4b8zAkefym5u0KWN72boWyjNpza4Bl
	 dugV0OmoNmU8lRyj0CvIJdNGs3JDBH1gQLdD0nxBqsYrzJZJUj8pumKWJ7yv5v5D3zPTq
	 IFB2st2wtNVzg2xecXY556cBLedzRFxnRZP3TX2YJjkXZVoGkuavzPm9jJuYpe4/5gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921962;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MA4XK1IAB6i1zb+9Y3ILmTjjEKYx70iQ9pXksJBECoI=;
	b=o6z2agQxvofkRTt+XUZtiPKisjR0ebZGMkVk5wGXe7NtNY0qgL93bAzIys2eZUxiKUx+
	 uY5RJs8xd3BaL11yCYNFXDNSpgaUrO/MQtHqspAUQD44VbZ8w/NfEBCq2dCX0trkpCDlX
	 n+lzylb3YsLUwFcD0aInTf8aDxZBAB97wvzVCb3axFZLLz23ntXNyIPmytNnyDjHm0b0i
	 kicIq2jUB82HZozNHlnDUD6N69wInKK2R98L7A/RmDjs/jOtmC2Oc2NTg5B+YI46H1QRv
	 x8HZpbw9Pl1/dlpBOv/titaIPWgs1FCnVuYiBrl45hcgyXR6LZ5O47c7wFOhE7Mq6TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qMTl+Jwp;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SeYiQjCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C258606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C258606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=qMTl+Jwp;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SeYiQjCx
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5UTM53168579;
	Tue, 22 Dec 2026 00:45:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=MA4XK1IAB6i1zb+9Y3ILmTjjEKYx70iQ9pXksJBEC
	oI=; b=qMTl+JwpG7FLH/YzaFgWGEq8JIhNt+Wn8ndZa76KjuhpFS4XOequnvUo1
	sAJIbKBoU7SkVrpd0UL91HDbafXVbbOqiBsW01rR+3Fzkbsn418yHwCsCLWECJGS
	iQCv/fIeYO+Y6WX98thEzAlR6QYiYJ75gtE+JyllQuaPwXKZ3aIIes1m2r6CHSlz
	kahQ7glORwXhXnpmXFK4UirHucwTcJRqIv/pF0HcENxmcnDNnABG7quIYgL9Z0OS
	fJXCPWDDf7MDQBo81SQfS4zPJEovkOWoiWaPFM38uqCdZt778CONB9C6JHICgNi3
	fC70ZloTvhAbwZxta2dKNGu7RdmsQ==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011010.outbound.protection.outlook.com [40.107.208.10])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jpwjtf2yb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:45:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LVukTzMmLUfxN6PBhLQcU1Tcu0Vha7lxQa4YQHVtW1OIRqoN50KGrGvlzy2LOl00V18FCjsTv8sBClbWYCa2SFaZq1LJykyHNids2gsVybdc0XfGi8UYNX5NYKjYUI4XGKkm2dultFIbdICAplzvbPRGDWJL7WlpVciz5VSFl0Ws8gAG6uKWeYX+uNCC1D2+UcE/SUn+6eqM0roAcKmgOWDduH+i5bziQw5MqKbrZgUxvuygiF9O2CT1zXKdV58vakp2jzU/fOIqjH8EqIYsHjDiFuqCSY7gLa4sTmeYEN6hUNh/fo1YJ33WZyJ5Qa4NySK0riu65sD9NLAKcgKC9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MA4XK1IAB6i1zb+9Y3ILmTjjEKYx70iQ9pXksJBECoI=;
 b=G7UeIeFMrnOUjlHD1qmXPrZU6TtCwtFeJmYuG0pLM4fdVhFmX2WOIdGyIvZhPZU5xNkIDpk0vOZ2ZTzGEkj4chWjlOc/lEYQ+XNAFGeG6O4I1wk6d/QjkgvrSA3FP170ykuCOijH3R2BZegxHG/KA7hPeh38VAtzOqvJg5TCTqnJkZ89c2ZGjKC0eX/429mfs5Q4lh/uyP6NQk6gvn1qtYZMqfZz4MeaaIwgc4gBVZFZKXXFihROVs6irUhAaTqX4z16PbNGWZM6DAKnwuW0FMCr6Q00C9oLcp0Z0J6MuKIEEOoOcGBLjeCQkj92pFmpXK3hlN5Ip670u3CbfuGXbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MA4XK1IAB6i1zb+9Y3ILmTjjEKYx70iQ9pXksJBECoI=;
 b=SeYiQjCxMzXqSliOOeYgdbsr2yw81ge1ncAIkJKX9OTPnSGCsrbvcnIBZQnt5ef8OobbhgXMT0G/9AThGeRe8/Mpf+o72+PlCFmvJ0Z40UGvoB49QeBtCJZPPQ7v3zOpXvOE5NKS/FjnbmpaXkNcM3V/eXTL2lFtzKfxPgPfZ38=
Received: from IA1PR10MB6193.namprd10.prod.outlook.com (2603:10b6:208:3a7::21)
 by CH3PR10MB7503.namprd10.prod.outlook.com (2603:10b6:610:15f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:45:49 +0000
Received: from IA1PR10MB6193.namprd10.prod.outlook.com
 ([fe80::b717:630f:4ccf:86d2]) by IA1PR10MB6193.namprd10.prod.outlook.com
 ([fe80::b717:630f:4ccf:86d2%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:45:49 +0000
From: "Ray, Abinash" <a-ray2@ti.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
	<davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Roger Quadros
	<rogerq@kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "Vadapalli, Siddharth" <s-vadapalli@ti.com>,
        "Govindarajan, Sriramakrishnan"
	<srk@ti.com>,
        "Anwar, Md Danish" <danishanwar@ti.com>
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
Thread-Topic: [PATCH net] net: ethernet: ti: am65-cpsw: fix double free in RX
 channel cleanup
Thread-Index: AQHdkUhwhV9M1Dx88Uu46f0XUjNMXbdnb1KAgAEuQ4A=
Date: Tue, 22 Dec 2026 06:45:49 +0000
Message-ID: <d6e7674b-ece1-4aed-8f26-2198edc909b0@ti.com>
References: <20261221123929.2656673-1-a-ray2@ti.com>
 <179785703792.382735.13920294564113880418@kernel.org>
In-Reply-To: <179785703792.382735.13920294564113880418@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR10MB6193:EE_|CH3PR10MB7503:EE_
x-ms-office365-filtering-correlation-id: b9d74896-4601-4c49-a442-08df5ff736e1
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|38070700021|56012099006|4143699003|22082099003|18002099003|6133799003|10067099003|261009223027099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003;
x-microsoft-antispam-message-info:
 ykkcjEa+JkwMCuXXCv3k6tOBpytc5cniqsZVBt+he7FWw6/bclVPcXYADYm/9UemrFGlNplcBBtXJVxiDaJhkg9Bbbcti2F5XviTEV7Z0tbVPpuuSGGP72t5shZ5RGn+T7SJlbivIQZnmyjhmKV7+EnHlrCpSvxVv4QQvmwp3Y1+MT82nE6a23TOEaU2vlgKC9doOFhAA9LcV72X5RlowSWQ7XvqZW4akcdcnUr9zDW1oHfjSua3bJjyoNjTUur5m75fsrrVtKxmYzrffCYQQiw5NxhtP95RWxHJAg4faFlZDDjUYVy+LNC2DzpQec9rUlQzUm+NpgEUrDERRy67CrpE6Jz2gegf+yKk1voSFoAMMiQQ3JrcRuDRqTM6GhUCbtZ950G8N0H8SgWxpqI53UjkB/hVvHhDzuEj21Zcxd5RNnHdwCNAHxxJpNk1SSFGVprTxve3oapT3L4bKrnK/o0iATXg0BLVrn6hxCSW8JR8H82hX7uJow8wE28FLHE9I/znuZqTeJNi0tMlEfpx6IJbgdgr2/5QvTeU3nSaDQtZUPgEYy0r8TqVorKQtkZDuIBbk/PH22pEzl+HSI9e8gjhCCwiFaliFrsUtVitvVa3wU7UKDzzLZywgu6NF5Nm1YJSN8o2EsqQGAYqwr8ewwXJtt5QHLojD+SyMqSO2AhDlhqG/amzWca/OXYKxgYeKMDeN6KLzLixaRqCg+cAO5zBMvu48e+fKdKgbmWIqYA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR10MB6193.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(38070700021)(56012099006)(4143699003)(22082099003)(18002099003)(6133799003)(10067099003)(261009223027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YVdHa05VV1pBbk9QY0kxaEtKNWJHKzRyMFlpWVFINVJQcVZrMVVmZ0VxUExV?=
 =?utf-8?B?aGpTdzViVWpSNGhpaTEyYzNFaHdHSkRMbk1iYWZHdHRsQ1Q1VU1JYnRHQzFL?=
 =?utf-8?B?cklnSjNmNG5ESmErQm1pNFpDTXFUbmo3OHdmTVJna0xLVTY1d1JPRS84b2ZU?=
 =?utf-8?B?S09LblZqZzdUNGErYjcwWm9pcUI2emNQcDFpM2Q2QW1SLzVaL0dHUDA2cUlq?=
 =?utf-8?B?UGZURTdGZFhFVFhEMTk1UDArSjkwRmxuRkRUREcveEZvN2gvaW9vT29lRTJL?=
 =?utf-8?B?bVdxRmhvclA5RmFRZTBZbzZ1dFBGUDNHNm43ZWJSbHVCaWhjYWN3bG5XNG9C?=
 =?utf-8?B?ZExNczM1am5lRVF1NFozTEJ0bS9Zdm95SUpCY2tiV2wvRW5td2hNcER0bEcr?=
 =?utf-8?B?Rkh6NU82Wnl5L3pqYTRzY2VuVUg5NGFKa2UxTXF4eldoK2pPUXVGcmJXVHRX?=
 =?utf-8?B?QjNNeWlTZXkwYXAwUlBocHlCZzlhM2VJUGIwL0pjNzRpTzJBbFZHWVNreTNT?=
 =?utf-8?B?OFRuUldpUlgyeVlPL3I0Q2hsbUxoUE1pdnU0MW9HYWc2QmRtdXRpV0hncG9x?=
 =?utf-8?B?TVR3MGlQRHYrclc4VVlpSXgwS0JtQWlWdGllTUpKWENjUUpvSzl5MExyQ2JQ?=
 =?utf-8?B?SFVtZTVmRGdPUFJSWU9CcGUwN2NxSW84djl6WlF6UUE0bDJpVnZxNjJtUGpx?=
 =?utf-8?B?Z2ZVUXpMUVI0ZGoyNGpMVVBDRmV1aDMxTE5GYzdZandkSmRvNlZsU25nWGJX?=
 =?utf-8?B?bDJUUTZVakJzckN3NEF0dmxRWWZmTmZvSTVXdG4ybnlkWUM2L2ZIMUQ4cXBH?=
 =?utf-8?B?WC9BWEJPUW5SL0xDRzcvYkM0RzBrdVpXTmUvczU4eVhoaEJmczlONFdBUjAy?=
 =?utf-8?B?ZXV6TTU5ZmFvckZibERoYnQ0SkwwRGdpZXhpVndxSXR1aGhCOURSVlk2UXZC?=
 =?utf-8?B?U1c4Q29UekJodFk0TDVFbVBIV2V3STdZM0FLc20wRllXRzcvdnRqUm5pcmY4?=
 =?utf-8?B?Mmsxb1BiRDIyUGpqYnRBUmhzZ3F2aTB6bjIzRTBtM21RdlZYMFU3ZnlVVFhE?=
 =?utf-8?B?eGdHZ0x1QzVReEZJOFVKMFBWeFdoY0pXUWtzdzBDNzAyTDlEemFoeDhuQ0Iw?=
 =?utf-8?B?ZTFXMGtleGdXdnpob2xMUms1NnVLeEJwaW44SDNxbEtpYXhKa3BYTkdKdWxu?=
 =?utf-8?B?WXgwMVdCNlZUMTNkcVlXMGJBQnJlTGd4MTNSSlpDZDk3bzdIekx4OXZsdnV3?=
 =?utf-8?B?dk1sbkl2R3JkdG9jNm1lTksyb0QvTDdZUFYxakFGdkd0b28wd0hKY2xnSmR1?=
 =?utf-8?B?R2R4eUVCSWs5ZS83UTBUT3ZZT29rSDkrVlZuMkduZ0twRmhQQVFrQVdPMmkr?=
 =?utf-8?B?OVJtZVB2d1hJRDk4Y2lTVFlXcFM3QmFqQmozb0JTbndVZ2tabk44MTJNcFVD?=
 =?utf-8?B?ODFjL3hQbnhRTmthZERDT3ZvUnlkSGtTYUZJcERPSW5DVGZ3bWsxK2JxVVBB?=
 =?utf-8?B?N2V6bWw1cC9hdlVpSXFkb0hnSy83WTVZZ2RqU1ZBbHk1QU5aMGQ3QkZHVUYz?=
 =?utf-8?B?dkFBYUF0bFNsYm05Q0d0KzAvYXlRS1lLc0NBMHpSYUNQQmVCL2s5dzZVUUlU?=
 =?utf-8?B?MGJkdmd4aUxJbzY1RDZPOG8vbDZSUDVha2g5RWx0ajlKUnVaT202b0dVeVcw?=
 =?utf-8?B?UWgyWlNiMERBZWl3NGNlSzJDSFF3VjBPL0U1WXRkN2VhQ2RuWDlXQmpnbXd6?=
 =?utf-8?B?SDNPV1BoSUdqMStWOW9LalBsamcvckJQeDNITWVxU0kyNEZiclo3NGJrVW1N?=
 =?utf-8?B?ZG5iTm9NL21MMS9QU2wxVE1RcTdVTWtWNWVrYWhzcVp2QmxUa2E1TVBwSHdR?=
 =?utf-8?B?aFhkTDNXb2hQbzVzaWxRNXlWN1FkT0k5RzkyMFJsbjNxTFR6TDNsTWhOQytB?=
 =?utf-8?B?UmRjeENXVVdPK21OUGgwRVRpaHhqWVJjcjRRM3lTMytkcXJlVVJHZ2dkbVNC?=
 =?utf-8?B?ZUgvTWNKWWUyMHFhK3cwUW9HNEg5VEJCcldDbXAvT2kzZFVOL3lKSW1WZGc4?=
 =?utf-8?B?U3dOZE45REpLbE9BUkc0WnV1dm5TSTR3a3FxaWxNYzloMi96RGxyK3Vlajgx?=
 =?utf-8?B?MDdPNUhCL1pUWG82RWxpaW12MFVrcFkxSndjcDlRSGpublFkbzdhOElkRnFS?=
 =?utf-8?B?N2tWcGpyTnBMemJMWmRKSE9qdHh4VDhuVG1iRjJJSENXRXNDYjVlRURWT25Y?=
 =?utf-8?Q?X7ME0yLh+4wHcOgehKh3J3jfL+AUlL/nSTQks2sY/g=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <23951298F853EE4C81729B41F5A0D901@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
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
	HwB0VBU5tRb/SPQCvEYh7zjoUjk0R3fXHqXyr6AJ6jHzwI34X8gSIEj5YRt9lXchko89OhrBtsCiiKdEFpmOS6XVqVvjlxR1l1sZgtMCV5V7HIC1v/v4O5YieOY9NQPZFnjSiSgJnQ9aA7rJ/ZJ1zj3DJ9U/YYGnL2GWJjgEco/Qo1Fyy+b8k9E21JMpvR60HAs13LRekWwmuCHR9d8L3CH+3FwGvQI8Jr3T8U+f5LQgxvrCfMn+vbGxllH6qsNSPblX3hRnRlT0S2ZjBajZtDWh56/33ErHfmS9aIwg9ihjL0ahvVC4oIpSBWME/nmcFOj7E3JcvF52n9ItMY01Vw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR10MB6193.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9d74896-4601-4c49-a442-08df5ff736e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:45:49.1227
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LesYY+tZAjYB/L9Z3Xlw/sA/YzeuX8CnSByKHhuPeQ5IhD879o7U/CQKOAW98gv4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7503
X-Authority-Analysis: v=2.4 cv=eaeo7LEH c=1 sm=1 tr=0 ts=6b2a1ca0 cx=c_pps
 a=S6sZQAOjBorY7schPX32og==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8
 a=zIuA0XR_FEcontg0qdUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfXw/HoNyhlY+tY
 orvYtg3TzeNHMhmNaNvZhHo4ZlUfIX36k2x22jhw0oW6k8jW/2wUDKBPjFE71jjiYzE9mcPXWaX
 ZaGKJZAiZm7fR8RPPzsmVIfY+z2chqI6GYUPhGuKsKUp7nELSziseLrXuOtGss4Apy+O2pi0DQ4
 rzh9iBbaIVhZR4eR5nuDFbXs3sM+7sOqC/NjV/mXFW1qIWtNpe55HgzlsEviHde40+VxWbX4Thy
 lgAX5LYwF38ZYvBzLCas2dKJPisVD5B2eNg/NGBPbpPWMl+1M7DV8bjDdkajEpSxRuJ32GvoS8s
 wub1XGl57mlYypRWLkh9FrPcNjao1UagLhoWB8IhB+VtFxhlSCgvq7KK7nxuEatuaZ9nMJ91a75
 pzBtaaqoYIrSKeS1lFO7ll+rxp7fDS3b+OgKRA9R+sSA87Paa5SXIa2d3gtzOW+MSDUxtl5rKED
 WhO1Jfygtb2QXzcglHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2udmo1TNNJbD
 mP6sQdNdFTd0ygC1QGbeX6Czn6Gt2BgC/UiX2FZGzNXhuyBb0D8bcHHXah1n2Ba9KBRwxmBaurY
 6MpccMJBTx4jN24MFrwk3LZHakmnaEw=
X-Proofpoint-GUID: 977oX7xA5yAxUCpVgxMM0eeQKIiix-4z
X-Proofpoint-ORIG-GUID: 977oX7xA5yAxUCpVgxMM0eeQKIiix-4z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 bulkscore=0 clxscore=1011
 adultscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

T24gMjEvMTIvMjYgMTg6MTMsIG5ldGRldi1ib3Qrc2luZm9Aa2VybmVsLm9yZyB3cm90ZToNCj4g
SGkhDQo+IA0KPiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNzYWdlLiBUaGlzIHNlcmllcyBsb29r
cyBsaWtlIGEgZml4LCBidXQgaXRzDQo+IGNvbW1pdCBtZXNzYWdlcyBzZWVtIHRvIGJlIG1pc3Np
bmcgc29tZSBpbmZvcm1hdGlvbjoNCj4gDQo+ICAgLSBIb3cgdGhlIGlzc3VlIHdhcyBkaXNjb3Zl
cmVkLCBlLmcuIGhpdCBpbiBwcm9kdWN0aW9uLCBoaXQgZHVyaW5nDQo+ICAgICBkZXZlbG9wbWVu
dCwgc3l6Ym90IHJlcG9ydCwgbWFudWFsIGNvZGUgaW5zcGVjdGlvbiwgTExNIG9yIHN0YXRpYw0K
PiAgICAgYW5hbHlzaXMgdG9vbCBzY2FuLg0KPiANCkZvdW5kIGJ5IG1hbnVhbCBjb2RlIGluc3Bl
Y3Rpb24gb2YgYW02NV9jcHN3X251c3NfZnJlZV9yeF9jaG5zKCkgYW5kDQppdHMgY2FsbGVycy4N
Cg0KPiAgIC0gV2hldGhlciB0aGUgaXNzdWUgd2FzIGFjdHVhbGx5IHRyaWdnZXJlZCwgb3IgaXMg
b25seSB0aGVvcmV0aWNhbA0KPiAgICAgKGUuZy4gZm91bmQgYnkgTExNIGFuZCBub3QgcHJvdmVu
IGF0IHJ1bnRpbWUpLiBJZiBpdCB3YXMgdHJpZ2dlcmVkDQo+ICAgICBwbGVhc2UgaW5jbHVkZSB0
aGUgc3ltcHRvbXMsIGxpa2UgdGhlIHN0YWNrIHRyYWNlIG9yIGtlcm5lbCBtZXNzYWdlcy4NCj4g
DQpJIGNvbmZpcm1lZCBpdCBhdCBydW50aW1lIGJ5DQp0ZW1wb3JhcmlseSBmb3JjaW5nIGszX3Vk
bWFfZ2x1ZV9yZXF1ZXN0X3J4X2NobigpIHRvIGZhaWwgZHVyaW5nDQoiZXRodG9vbCAtTCIgKGEg
bG9jYWwgdGVzdCBjaGFuZ2UsIG5vdCBwYXJ0IG9mIHRoaXMgcGF0Y2gpLiBXaXRob3V0DQp0aGlz
IHBhdGNoLCBLQVNBTiByZXBvcnRzIGEgdXNlLWFmdGVyLWZyZWUgYW5kIHRoZSBrZXJuZWwgdGhl
biBvb3BzZXMNCmluIGdlbl9wb29sX3NpemUoKToNCg0KQlVHOiBLQVNBTjogc2xhYi11c2UtYWZ0
ZXItZnJlZSBpbiBrM19jcHBpX2Rlc2NfcG9vbF9kZXN0cm95KzB4MWFjLzB4MjEwDQpSZWFkIG9m
IHNpemUgOCBhdCBhZGRyIGZmZmYwMDAwMGI2YTEyMzAgYnkgdGFzayBldGh0b29sLzEzNjQNCg0K
Q2FsbCB0cmFjZToNCmszX2NwcGlfZGVzY19wb29sX2Rlc3Ryb3krMHgxYWMvMHgyMTANCmFtNjVf
Y3Bzd19udXNzX2ZyZWVfcnhfY2hucysweGY0LzB4MTc0DQphbTY1X2Nwc3dfbnVzc19pbml0X3J4
X2NobnMrMHgyNjgvMHhiZjgNCmFtNjVfY3Bzd19udXNzX3VwZGF0ZV90eF9yeF9jaG5zKzB4YjQv
MHhmMA0KYW02NV9jcHN3X3NldF9jaGFubmVscysweGQ4LzB4MTdjDQpldGhubF9zZXRfY2hhbm5l
bHMrMHgzMmMvMHg4N2MNCi4uLg0KRnJlZWQgYnkgdGFzayAxMzY0Og0Ka2ZyZWUrMHgxOGMvMHg0
NDANCmszX2NwcGlfZGVzY19wb29sX2Rlc3Ryb3krMHgxMjAvMHgyMTANCmFtNjVfY3Bzd19udXNz
X2ZyZWVfcnhfY2hucysweGY0LzB4MTc0DQphbTY1X2Nwc3dfbnVzc19yZW1vdmVfcnhfY2hucysw
eDE2Yy8weDIwOA0KYW02NV9jcHN3X251c3NfdXBkYXRlX3R4X3J4X2NobnMrMHgyYy8weGYwDQph
bTY1X2Nwc3dfc2V0X2NoYW5uZWxzKzB4ZDgvMHgxN2MNCg0KV2l0aCB0aGlzIHBhdGNoIGFwcGxp
ZWQsIHRoZSBzYW1lIHRlc3Qgc2hvd3Mgbm8gS0FTQU4gcmVwb3J0IGFuZA0KImV0aHRvb2wgLUwi
IHJldHVybnMgYW4gZXJyb3IgaW5zdGVhZCBvZiBjcmFzaGluZy4NCg0KPiAgIC0gV2hhdCBoYXJk
d2FyZSB0aGUgY2hhbmdlIHdhcyB0ZXN0ZWQgb24uIEZvciBkcml2ZXIgZml4ZXMgcGxlYXNlDQo+
ICAgICBtZW50aW9uIHRoZSBkZXZpY2UgKGFuZCBpZiByZWxldmFudCBmaXJtd2FyZSB2ZXJzaW9u
KSB1c2VkIGZvcg0KPiAgICAgdGVzdGluZywgb3Igc2F5IHRoYXQgdGhlIGNoYW5nZSB3YXMgbm90
IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJlLg0KPiANClRJIEFNNjI1IFNLIChBTTYyeCkgd2l0aCBL
QVNBTiBlbmFibGVkLg0KDQo+IFBsZWFzZSBkbyBub3QgcmVwb3N0IHRoZSBzZXJpZXMganVzdCB0
byBhZGRyZXNzIHRoZSBhYm92ZS4gSW5zdGVhZCwNCj4gcmVwbHkgdG8gdGhpcyBlbWFpbCB3aXRo
IHRoZSBtaXNzaW5nIGluZm9ybWF0aW9uLCBzbyB0aGF0IHJldmlld2Vycw0KPiBjYW4gdGFrZSBp
dCBpbnRvIGFjY291bnQuDQo+IA0KPiAqSU1QT1JUQU5UKjogSWYgeW91IGRvIHJlcG9zdCAoZm9y
IG90aGVyIHJlYXNvbnMpIC0gcGxlYXNlIGluY2x1ZGUNCj4gdGhlIHJlbGV2YW50IGluZm8gaW4g
dGhlIGNvdmVyIGxldHRlciBvciBjb21taXQgbWVzc2FnZXMuDQoNCg==
