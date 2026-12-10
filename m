Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874820;
	b=vos3/i58YKovdhp+mS1rVvie6HcxAG2nahPLiF4hPzhhbbFl4qS29rJrNSJGb/mCbIT9
	 dofCpE/oNg1oWaJGg2EvQFlxsi/iU1qX7uGu+GCsZm70fCO78fSt4IJPDpCrVTY2PFCWA
	 JoESt6xvny4NND7kA7IA+385maNXgoBIXJKzHE31+9Lecczmnd82BKj4IK3dW37yFZZvc
	 I7CK+GwZv1JJrFiy2wv+e4hA3EwqCiWcgW2CbRuvipG9q02aUmqOiT76dkp8BtYX09UPp
	 SLt2VnRKaaQtSiiwpvUQqu0ahkiVmDhZlofGF76flgH0QOBuHLC8ZqjlTAvzAQwQh1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874820;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0LzInTIIDxrF7efzUnFZtWNXSTIpVxqI9IYm+ISuW4Q=;
	b=eduBIcCurdgtG77PzQV9qamc9iqAgjwG6cbc41K/hqr8E46FhVWxJaPpFgGE0m7xMcfv
	 7R5GfsXgd3tPB045vts1XOrnMZJh2yhXvfA8aBKv00mtw4iuSf38/Hp/KhoKZVCR6axXj
	 HbM9MQHdS8jEyxlGKnQa/UT4sRJG1713t0lI25QtQWf2//sKR8pqnNTf4mD11LkswZzDN
	 2zchT+ULgA/UDC0WOQvDcT8w8kr8a/906hSW7BhEh7CnlQYDfA3Zvyfzkxi47P3rEXhTR
	 HXz9He9l6DeiefP7eVsR7+mpkChIZOlnQxGEWpuQTQTfDHgH/swCavGKRU/tC0C9GTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=2Sx5TvGw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.27
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010027.outbound.protection.outlook.com [52.101.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7702606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7702606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=2Sx5TvGw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rzu1ib3a9eNuSTA24/x3qXT9h7kMu+iGecgGKId0Tro4h85Yacv42zCYWT2nwwcJZ9wwVW8QWlb+HyXLO+p07RIp4LhAJT46Gro2BuIl1R2eiiTSaHyO0qQyJyf1T+oCz4RzcBisngD/u4uL/uGr2gjoc7mIRhZH1d2jP+Axtc8Dwl0yMe+NRrx4DBdf05NPuUDV/ceYfKHYR81D/oKtt8xw8e1ptph5aiwBu8LyhaKlxLhWxqVqN5igLhslph9mu7bfsw6HMfTjIgTBfAzD9jc2EvyKF6VDe6kZeBIRdQV/gL0Wq0xgAsHAFGErbaRSlTwkmqy3w2/6Oa0tEHQksQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0LzInTIIDxrF7efzUnFZtWNXSTIpVxqI9IYm+ISuW4Q=;
 b=fvcK0UYRS44XWkRs+ejvs77Z9mz7uagOrHV6qifh4idePDjvewlGS+5GAeVAgXzIiFPfqOkCQyQ2xRH5h8wBTDxIGjNzcjkTSZ6qoq6LXYzyqSWKoS0AAMXygyRtZ9aLcDwkipH9pjMytYNYQT6FBsW/vg9i4LhDAphbDAM+GYMFOdGHNHAa3yMunjfOLeiYPCm1I4/stOQqxKdsllSh9Ca0veG1pmeebZBko159FY6OWxQ8ki4pyfSazzXn0sZ8iCpmD0N2BKny+JvxBtv0Ge2buhTsqyOtAG7tUNTTsERq7syUWL9NJB5iLYR+PEgM/X/l9UR9WWDckvkSo7vTnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0LzInTIIDxrF7efzUnFZtWNXSTIpVxqI9IYm+ISuW4Q=;
 b=2Sx5TvGwfOSFuDrT4zWUxr+XsuJfdMTq1+SNpqG3jOxHJmWbsZG7bF2JwSRpU1ZZO+OZUAAgbjajz5grK5dWS+X7i5BzbJWg7m2pjzl+DLZpM5TI7KQ5jGFtkPZTP4T7mcCTov6BgXm5x7beQvtvpFNoSlspo+5UdCv4RxBa0ojV2UZXtSn8vg4wdgFKO6Aeq2L69/zdNIkm3SZGcvflOvQgoZB0i+/x9zm6tsf3khvk3W7vk2S8c6JV/SJLFu9jN5OjWe6hsXJwzyZFRr3ysrJd9XJem3aX9AeN2MQu/xpcq6RnSoE9f4woKHBK6UedhK6m4A/yVNHl+AEPqxHY1g==
Received: from PH7PR11MB8012.namprd11.prod.outlook.com (2603:10b6:510:24b::7)
 by DSVPR11MB9742.namprd11.prod.outlook.com (2603:10b6:8:34c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 03:53:35 +0000
Received: from PH7PR11MB8012.namprd11.prod.outlook.com
 ([fe80::71b7:7099:a6b4:4bbf]) by PH7PR11MB8012.namprd11.prod.outlook.com
 ([fe80::71b7:7099:a6b4:4bbf%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 03:53:34 +0000
From: <Parthiban.Veerasooran@microchip.com>
To: <netdev-bot+sinfo@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
	<linux@armlinux.org.uk>, <netdev@vger.kernel.org>,
	<UNGLinuxDriver@microchip.com>
Subject: Re: [PATCH net-next v5 0/5] net: microchip_t1s: fix collision
 detection on PLCA status change
Thread-Topic: [PATCH net-next v5 0/5] net: microchip_t1s: fix collision
 detection on PLCA status change
Thread-Index: AQHdhh9dwZPHjGH9YE64EdFtFDfMVLdRM5GAgAR0PYA=
Date: Thu, 10 Dec 2026 03:53:34 +0000
Message-ID: <86a556a6-2315-42e8-93f6-a71b9b8ad0c4@microchip.com>
References: <20261207074817.735437-1-parthiban.veerasooran@microchip.com>
 <179662994914.3307.14879904290180844237@kernel.org>
In-Reply-To: <179662994914.3307.14879904290180844237@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Mozilla Thunderbird
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR11MB8012:EE_|DSVPR11MB9742:EE_
x-ms-office365-filtering-correlation-id: d8a44614-f77c-48ca-cc03-08df567129e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|261022075727099003|10067099003|261022105027099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261028144727099003|38070700021|261026121527099003;
x-microsoft-antispam-message-info:
 7ck9sy50a9sWfkEGbHe+zh9zf3MmjY5L58lekercO7lX6Fseh6MrVsdDrwFirht7OlDYEpZj/wy5S2O1R9JuIOAUjLQFJGUSta7m73YZmMSwdycAGPIA9CMZGpWBkDQTOdOHcn2cIIgsbTzRKpAeAgdnrCbsNfZhueRTOhlFHEC8bqeoMsnanf9KvbgKb1VAsNA9PFPEjnpAJnqLyD3ZosepiedgjsIx+wtpQSKPvNDqTf5GOqHSyF4LnIKfUEhK+unAmQfG+GL+gC0ggz1JLITPaXyRrTMMsb1clQLbHW3vCMrRP+4qvVQCRI9NZ6ZJBlR2LKBf0J9EikeyNVTD7s/UzkJYFUHqPEArom5np03Xi3WZwcRNaPH6dBqn1IZHVArji1+Y3bpCQUQ4dIWxSRe3fyeO9PnWNoFjkOUJLnbGIhtprOV2uDbpfgBaFc0ak7NKAHmNPD7ACFgz2OlCqpfW95510WQQ37+b38G6aBK8i3LKz2BVuZ//qdzGWXrZUXEQEeL7/YdsYvW4qujl0BnBaQswZvMDDh4ldnFzPYw97e0z3HI5j21qQAHVutZMRtGuvOOb9jaZRtybya3oJW71g9NKpcOL/FdT122LdYoQ/lOND8FBLCGLb6sA1iwheF8XOvqrY4EszAYvQ5ci/paGFSYrS+liDTG2nSPX/JGMnhj72M9Fr2VTatOeD2AikmFvbQV5wGoFlwgOYc2BPcoDZjBGQUkcHlswdAvV04w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR11MB8012.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261022075727099003)(10067099003)(261022105027099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(38070700021)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V3dLNXppR25PWDZlS0F2TzV4WmtnZDZ6MEhSZndWejllYVduUERPYXVLaitn?=
 =?utf-8?B?TkNnaGlpRXNUQnRGM2tHL3VmcFdTRlVxeSsrMVhaWEd1ME1XWEs1ZUh6dS9B?=
 =?utf-8?B?elJ5WG1EdzYwQ0dwUGI0cUc4K3hWdkEvSC9TYkh1cmxwTXBWQWIzaEpSaUhk?=
 =?utf-8?B?Q3krZ0w3Y09EZGROcEp3aFhLbS9IMCtqYjhwa29rblRWUTdIUnZzTFlEM2FR?=
 =?utf-8?B?SGlvalpjWGQ3Mmd5NlMxUHdYeENSeFZDeHoxQ2ZxWUZtUXM0Z1JIbmFKRnRN?=
 =?utf-8?B?L2I4TG5CSnFtZ1NYeTcwNDcvTk4vN3FEUW1QZ0IzM1MrWVUrSHFDYkEwbmJU?=
 =?utf-8?B?RWpJK3NuODh6V3cxQnlXRmdlcHljdFlabUROMHN5TDBFWVZ2d0lNSHdRUlZq?=
 =?utf-8?B?T28wY3RrWWllcDNQVFE1NUM3dml0WElETjMvcFFxMGErakgvVnNmYnBET3ZD?=
 =?utf-8?B?NU1aRDJML0czSWlkak5GTUVBVFV1eWx4b25UMUMzNXhYT2UvSElPc0MzSjQ3?=
 =?utf-8?B?WVJTaEZrYmQ5VlRKSTJCNVU5ZVZJenNqc2hOeUtzNCtGL2lkc0NweldxVC9v?=
 =?utf-8?B?UkhjTWl2MVlJWkVOUitIYnEzaUFVMERub3gvMTVXMk9VWm04TzhOak9aU3M2?=
 =?utf-8?B?d2c1Zkthb3hHeXRQdTVQLzJOUWkvZExqcDluYjdYY29IZTVxNFUraUdlR00r?=
 =?utf-8?B?YnVxQmVHbittU3ltT1RRMDA0aXdyZGxnOURleGxrM0xpNGlOSHUwOXYrdDZD?=
 =?utf-8?B?UzBTVWxrL3Y0RmxvNitlMjUvTENjOGRKc1daVEZkSTRFZmdaMS94d0Z6UHp4?=
 =?utf-8?B?K243WFMwY1ZiUlp3TGo3TnJtR0RKY0R1NDdsTzF2RFpweEVjaFV4c0FrLzJH?=
 =?utf-8?B?TWx5VFlkK3E1VzNtSnhEUnFtbWhVWVZyR3phOUIzVEJBeDVYcHNBNlV5N0dO?=
 =?utf-8?B?NmI2ZUZVTFlBQ3FIRm13dXJDRndTc1gxYTl2MklRWWZrWGI1VjBDV2RxVVFH?=
 =?utf-8?B?emFyRUNNSmV6S3lEU2V5NVAwc3EyelZhMzE4Y1BBRkZHbytNdE9ZemEzQ01u?=
 =?utf-8?B?TU5YVlRVNzZITFkvTmk0YnRVY0pBdkhJQmVleTN1SmNUSzN6QzNqQjNFQ2ZP?=
 =?utf-8?B?QXVBbXQwRlJMTXJGNWdUK2E5TlAxb3I5N2QrUnZTS3pEU05rR2QwbXZiT0RM?=
 =?utf-8?B?L1FuVE5RaXRrbU4yb2tqZFpNcmYyakhXWnRJRkw0Z1htbjZINzArR3dXSG0z?=
 =?utf-8?B?VGlOZU1ScXdBNnJiMEY1MzExa3ZyVUpsSmZsQmFPbUE2WExiaWNseVhjWlVo?=
 =?utf-8?B?ZGtMbmtORGRCWXFaS0phdWJCOHpiSXVhQko2T2ZrZi80YldzaklXZDl4clpZ?=
 =?utf-8?B?clRYaGY2UDhrbWUxb2ROWUtVaXB3cGVDNUpQaHhUSzZRTTN6bjI0N0xWbWZj?=
 =?utf-8?B?bXd2RkZQLzN6ZkM3U3Rwd3hWM0RKK01VVmNKTlhFY2VKYlVjeTgvc3gyZmxN?=
 =?utf-8?B?d1pjeEpRWlR3UzR0R1dESzlueDB0QjBvWXo4SWJpU01ZM0NsQzNrRnZERXZh?=
 =?utf-8?B?Mi91RzZ4K1U5NXEzMW4xdHVCbU9XWHY3OVBkM0lHSVE4UFNvRlA0MUt3QS9X?=
 =?utf-8?B?ZUh5eVhXdDVlRW1zWEs1RjEzYkZqaGZMYUNSR0N0enNOMU9zdFpiVnJqQ2hI?=
 =?utf-8?B?OEp5OWlNV1I3Z2NlRDdWcHh5TFVYYnFrOVlFU0xHNnYxbW5OQ21rR1hUbDN4?=
 =?utf-8?B?VGxVOElGbTF0dmhsbXkvcll4MnFobzdHbUk5UHVrWFc0aVBhRmpLZS9UQ0hj?=
 =?utf-8?B?UUV5OFltd0VJck93WVpocTVSb0dlVnRwanQ5cHpiZDJqNjE5MWt6TzJ2RjFU?=
 =?utf-8?B?QS9vUFBtOFRDUTdrYnh4YVJid2tEMkRIakNZZWxjZjdLdlFVREdtWlN2bHQ5?=
 =?utf-8?B?eVdLMVk4VzYzb2daYWYwU056YkNZd1NVZktjRzY2Y3ZtOGpKUzdaM2d1anIw?=
 =?utf-8?B?eDRxRmhseEtYaHdoWnJJdklaUVRLTUhiMjQvRjd4ZzZFZ0hDTGxQNEk5SHBF?=
 =?utf-8?B?RzFhWjcvcGN2UFI5UXY5MHRhL0FnNm1YWm8xeTNKeXZZS2dSRFpiZ0gxdTR6?=
 =?utf-8?B?akIyR1lFQ3BIRC8zdjh6NkxBVjN1M0VnM3Yrc1A5ajNmS1Y2RUkxWG81TWV0?=
 =?utf-8?B?RW0zdXM5c0o5Q1FCdm84UE0vQ3QvUVZQMEgzR2JyR2R6WHlIdFpmTUhOL3Fk?=
 =?utf-8?B?OW5UMi9aNE1VMnlSTWJPMUQzR0dGY2g3UU1iZ0tZVHRzTkMvSkRlakNxSU1P?=
 =?utf-8?B?ZlFVRHE0R2p1ZnBzWXIwdURKelljMGVud0gvK1E1MGR6YlRNZkovR0VOMXlC?=
 =?utf-8?Q?QRK9fhb+7GlSF5j4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <403BD16B1A7C574C81EE46676A762CEE@namprd11.prod.outlook.com>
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB8012.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8a44614-f77c-48ca-cc03-08df567129e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 03:53:34.4045
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0hIHalOdWAUHu4nEC9OvKMFoJAbec0nACIve2NkmOZ0Veil6l8ZP6+vxAXJcoT/v9KERVZxbmg9ejHDqBFIRePvxAoc+iiDqGDYQAIAKaN1AKag3C3E3IvMoqf8uC97/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9742

SGksDQoNClRoYW5rcyBmb3IgdGhlIGZlZWRiYWNrLg0KDQpUaGUgaXNzdWUgd2FzIGlkZW50aWZp
ZWQgZHVyaW5nIHByb2R1Y3Rpb24gbGV2ZWwgdGVzdGluZyBvZiB0aGUNCkxBTjg2NVgvTEFOODY3
WC1iYXNlZCBzeXN0ZW0uIFRoZSBpc3N1ZSB3YXMgb2JzZXJ2ZWQgd2hlbiB0aGUgZGV2aWNlDQp0
cmFuc2l0aW9uZWQgYmV0d2VlbiBQTENBIG1vZGUgYW5kIENTTUEvQ0QgbW9kZSBiYXNlZCBvbiBC
RUFDT04NCmF2YWlsYWJpbGl0eS4gVGhlIGV4aXN0aW5nIGNvbGxpc2lvbi1kZXRlY3Rpb24gaGFu
ZGxpbmcgZGlkIG5vdA0KY29ycmVjdGx5IHRyYWNrIHRoZXNlIGF1dG9ub21vdXMgUExDQSBzdGF0
ZSB0cmFuc2l0aW9ucy4NCg0KVGhlIGNoYW5nZXMgd2VyZSB0ZXN0ZWQgb24gYSBSYXNwYmVycnkg
UGkgNCB3aXRoIHRoZSBMQU44NjVYL0xBTjg2N1gNCmRldmljZXMuDQoNCnB3LWJvdDogY3INCg0K
QmVzdCByZWdhcmRzLA0KUGFydGhpYmFuIFYNCg0KT24gMDcvMTIvMjYgMToyMiBwbSwgbmV0ZGV2
LWJvdCtzaW5mb0BrZXJuZWwub3JnIHdyb3RlOg0KPiBFWFRFUk5BTCBFTUFJTDogRG8gbm90IGNs
aWNrIGxpbmtzIG9yIG9wZW4gYXR0YWNobWVudHMgdW5sZXNzIHlvdSBrbm93IHRoZSBjb250ZW50
IGlzIHNhZmUNCj4gDQo+IEhpIQ0KPiANCj4gVGhpcyBpcyBhbiBhdXRvbWF0ZWQgbWVzc2FnZS4g
VGhpcyBzZXJpZXMgbG9va3MgbGlrZSBhIGZpeCwgYnV0IGl0cw0KPiBjb21taXQgbWVzc2FnZXMg
c2VlbSB0byBiZSBtaXNzaW5nIHNvbWUgaW5mb3JtYXRpb246DQo+IA0KPiAgIC0gSG93IHRoZSBp
c3N1ZSB3YXMgZGlzY292ZXJlZCwgZS5nLiBoaXQgaW4gcHJvZHVjdGlvbiwgaGl0IGR1cmluZw0K
PiAgICAgZGV2ZWxvcG1lbnQsIHN5emJvdCByZXBvcnQsIG1hbnVhbCBjb2RlIGluc3BlY3Rpb24s
IExMTSBvciBzdGF0aWMNCj4gICAgIGFuYWx5c2lzIHRvb2wgc2Nhbi4NCj4gDQo+ICAgLSBXaGV0
aGVyIHRoZSBpc3N1ZSB3YXMgYWN0dWFsbHkgdHJpZ2dlcmVkLCBvciBpcyBvbmx5IHRoZW9yZXRp
Y2FsDQo+ICAgICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSku
IElmIGl0IHdhcyB0cmlnZ2VyZWQNCj4gICAgIHBsZWFzZSBpbmNsdWRlIHRoZSBzeW1wdG9tcywg
bGlrZSB0aGUgc3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2VzLg0KPiANCj4gICAtIFdoYXQg
aGFyZHdhcmUgdGhlIGNoYW5nZSB3YXMgdGVzdGVkIG9uLiBGb3IgZHJpdmVyIGZpeGVzIHBsZWFz
ZQ0KPiAgICAgbWVudGlvbiB0aGUgZGV2aWNlIChhbmQgaWYgcmVsZXZhbnQgZmlybXdhcmUgdmVy
c2lvbikgdXNlZCBmb3INCj4gICAgIHRlc3RpbmcsIG9yIHNheSB0aGF0IHRoZSBjaGFuZ2Ugd2Fz
IG5vdCB0ZXN0ZWQgb24gcmVhbCBoYXJkd2FyZS4NCj4gDQo+IFBsZWFzZSBkbyBub3QgcmVwb3N0
IHRoZSBzZXJpZXMganVzdCB0byBhZGRyZXNzIHRoZSBhYm92ZS4gSW5zdGVhZCwNCj4gcmVwbHkg
dG8gdGhpcyBlbWFpbCB3aXRoIHRoZSBtaXNzaW5nIGluZm9ybWF0aW9uLCBzbyB0aGF0IHJldmll
d2Vycw0KPiBjYW4gdGFrZSBpdCBpbnRvIGFjY291bnQuDQo+IA0KPiAqSU1QT1JUQU5UKjogSWYg
eW91IGRvIHJlcG9zdCAoZm9yIG90aGVyIHJlYXNvbnMpIC0gcGxlYXNlIGluY2x1ZGUNCj4gdGhl
IHJlbGV2YW50IGluZm8gaW4gdGhlIGNvdmVyIGxldHRlciBvciBjb21taXQgbWVzc2FnZXMuDQo+
IC0tDQo+IFRoZSBldmFsdWF0aW9uIGlzIGRvbmUgYnkgYW4gTExNIHNvIGl0IG1heSBiZSB3cm9u
ZywgaWYgeW91IHRoaW5rDQo+IHRoYXQgaXMgdGhlIGNhc2UgcGxlYXNlIHJlcGx5IGFuZCBleHBs
YWluLg0KDQo=
