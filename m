Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798002621;
	b=fQtO7euwk6UDO2WOy1FrsVXa8gze/ARBmSbEEgy7N9bzVADpQyiAt2Q393+/qMhWkoi6
	 5ff5V9K/vVw4kAL8VHbaJcmEVWMlpPh6OZ2DgLps4rFfXgWP+0ss2BqVM8t89brR1DqE+
	 bj/iJ/uWztOjkqyV5nakBo2ZnHJtu1K5hyJ8UD4V8s+OdyMfcnVBHehC9nDvJFD43jhy/
	 vGq7a9zZnHnJtRriXzfisBlQku5Nk7fE8u6SYfyNBIjmlBQo4jO2PCG75d53gs7Lor83l
	 zfKPmzI8fBcmxNK0nGucLyPBOR728jtKbZmLAs+6gPm4Iil0Ot6yryegMl/I8i9zBeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002621;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=zKK7IG2PeEJduMhNZ/rXjBOQQ9FdayBiZD9XhF0qez4=;
	b=dfJys2azCguqxIrs2Ikxz1GMlo2m4yqIKol40Kdh6H4zzxZVdW0AUfNZ/nFyXlqm97hN
	 OIg0GXZt2yuj3HzS+bXt9hv3PLrr95aDFm1GQSc4AtHkft+Q5ewQH9xx7b5HvpTEA+T/x
	 r1mBpQlN1MQ/V3oTlhZ69EG6ACwSa/InoaLLyjF+f6CNWextqKyxdDH0CcBrXAiMMsiPa
	 e6Cm/THfhXbJeXq+LrMCBmeV5xeSFBlDswcZyAc+GqPFG1IbZLToXjpmkdQgRJ1fY/nei
	 OvquppRaOFPviDYiUFVmFDmYT6yuNX+Gqj/wKjYINJPmqTrnCL+oxaxZhb3svoplImA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Vo5B5DDW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.113
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022113.outbound.protection.outlook.com [52.101.126.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C10606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=Vo5B5DDW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fgojf0wr7+RMgfwXK/mcWWaHnBayaTExVFHgo/B0DCvgfG+TDjp3y/6038Nr+WqXvQ6pkRsaD0rBlrBHCdoJtl9Qmknw8TiYwpUDwJxapIVClPB3yvKKZkMP8/jBHykClL1Oa6OtYwxK7Gp0+c6AK64WJVTZ1aAp+eMOTS7EwcT9n6G8iyHCC8mMpFwh+e/6+QqRUH34ZtK6gduadgJ78nenPtk1S+8mwCq3bWG5OzC6U20pN48iTyFPRkj8GSd2c05xTMaYfdC+6wpYSyHOb/nuNuDRdkdVracW7uCDuB6yXw6pw8EztocwKmTrHx+mQw0Qe4airQPNl0UNF4v8xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zKK7IG2PeEJduMhNZ/rXjBOQQ9FdayBiZD9XhF0qez4=;
 b=Xm3jgOvqDFXytsTx20EKphY7DWDf/DhGSI01wBU7HgSGSbZCO0JZxUjIF4Wspy9lGo3qm1uMfnktsPFpEI8hwN9jigkedyn7kPFEFvF2yQGuIF40dO0Vqf9RStV+DCKLfX23SXwKvpVByctqU0n5awJfhww5VKvCP/wn5OqXU1/2ivVvAHTyk1d1qXSvpl8r8we+qqemcxVVP9S2NcGlo33j23GQfbR7zWyR/pNz9bockkJjwYAnwrP24lSN1keLYIVwwhNPw6JB9ngaiyqH9pEDqis7jerajPbKqbQlBvABp4IhLNxval1X2MvOxcFw+TMw4tpPAeiMeDeNkq7tyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zKK7IG2PeEJduMhNZ/rXjBOQQ9FdayBiZD9XhF0qez4=;
 b=Vo5B5DDWgMf2OGGB9aJBeIuPhwz7L0A84xY1vE0SPZmnX2l9jFnG2nKdcDCdi896G1JR83jVsfbfTT4Uum6eUe+kT+6H4J0RRGBIb3Q2TlAD3UPINZp5Pl/gffqCw2LtIAgeVPC8pgFoLVyDdLro1o4lvYU8ux7GUq6FQAKux0uwYeX3QvoUPTzIGV7aUjhvXXDHUrUH5Is8m9eJ6i5/rLZLjPjG+uEKqeMrM94//qx7mSgE4mg5tjY/WrOLMB7R65O0tYnfae4SuTgGFmcRM+MFwZ72O/L9X45oW8N9D+AB73i1wOk3QY3fpzHuWYT2HttshjJrN8oqB8zIuwnRvg==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by TYNPR06MB9248.apcprd06.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 05:10:16 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 05:10:16 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: "William A. Kennington III" <william@wkennington.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Joel Stanley
	<joel@jms.id.au>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject:
 =?big5?B?pl7C0DogW1BBVENIXSBuZXQ6IGZ0Z21hYzEwMDogRml4IHVzZS1hZnRlci1mcmVl?=
 =?big5?Q?_of_NC-SI_device_on_remove?=
Thread-Topic: [PATCH] net: ftgmac100: Fix use-after-free of NC-SI device on
 remove
Thread-Index: AQHdkR/hiNiEP0acjkSJLQiaUFLu5bdpv8aAgABUvnA=
Date: Wed, 23 Dec 2026 05:10:15 +0000
Message-ID:
 <SEYPR06MB5134AF27EAE601919959515D9D27A@SEYPR06MB5134.apcprd06.prod.outlook.com>
References:
 <20261221-b4-fix-ftgmac100-ncsi-remove-uaf-v1-1-a69b2dd513b0@aspeedtech.com>
 <20261223000317.3962764-1-william@wkennington.com>
In-Reply-To: <20261223000317.3962764-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|TYNPR06MB9248:EE_
x-ms-publictraffictype: Email
client-request-id: 3bbdc294-2072-4f71-9cab-caa0673fcd54
request-id: 5a8a3b29-5ff6-42e7-ad21-08df60b3081b
x-ms-office365-filtering-correlation-id: 5a8a3b29-5ff6-42e7-ad21-08df60b3081b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|22082099003|18002099003|38070700021|261102123227099003|261021121427099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 0IqVz7e13WMNzxluMhOTgGyK2FR/LWTLe0pd7AzzWqSXnQCR1NCjugDANpTC3O/+d63NiD9mrfjrfpVgs6W6uBPwwJMae3WKnThtIbWZEHE9HHK1qwERvbQuFbFvNXd0eZqPlmsNQs1by1bjdDGFT4cWfRhv/ivszzSy6+eGuRDn0qdKgZympeRpuwtHvSbSnT559lz2smlRr8Ha6roS6cDcQYLdsXYMqyX8c+czFUBrwZyzUfR71d7u01yceoJlz6oNg8gR7JyXAGX9kI9+VJmwENnwXDgBjSl8iHHy56Sc6nMeDg3HM2uLTIgTFEw9sdRfh9WjOMYIGbNhGSeUIsQ14tza7NAgEOyRutKXmijWUl22CyaRdkSA/id8zZyyxs+jHNpR7pl2eqeiG9/WLPGkt4ktz+RqCeraq7B2baENHqmgq5MmhiyMol8wZweEKJOkM+FkkGEkWwA1jA/WXtRGhaN1ki+XlnW3VGxg0dvSpD4q45iXURC8TMVSmv93jpxms2zacVPAyjhh1b4OfAJjPThY9O2ek5QVDDPOGgLv95lCO5G/uD4ky38rQIGsHFN+kZJP5XNTkYeb330zNKnzB2a7QAZ1JFpiniVODRlsCtmkKJX8OTXwFxqDSAhd9xrBIEmhEcxA+K79GKgwdgziHO0EKXFGKx2Fz7lk4Og=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(22082099003)(18002099003)(38070700021)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?MkpteHB5cVFuTW5iaTF1NXNsYVNmUm9Bay9LcWlYRWtUY05MNzIwTGRHSmhXWklR?=
 =?big5?B?anNSdllVd1l0Vkxncno2RERLTnpMTmZyaEZkc2J3c2tiVWNPR0dRU09vSmwrZ2ZH?=
 =?big5?B?VlFxcmNHV2MxcEZXRWZnNEl4YzAyNFVJa3lWR0JqVUtuQzZMNnJnNVZhNVp3TkJy?=
 =?big5?B?VEdMNnRhaUozcXR6RlRHV3V3bjF3a1NGTTdpNGpqM1Y3RGdVUDZtNzg5YXdrY0Jh?=
 =?big5?B?b2xweEQ4RHNidWlhVWx6S0ZzZXQ4b29WdjBTTkhXT3Ayb3hPMkdVWFA0SGl4cFkw?=
 =?big5?B?N0F4T1o5ZnJTMzZhL1Z2cVNFaXZLNTdHSDRoT1luc1pVUW9TNHFmdFZNcXlZRzV0?=
 =?big5?B?cUdrSGVzTC9VUm0wWGQrTWpTU3Vod0hkN3d0cGNmc0NkMDRJREJGaGN3WllxNzJo?=
 =?big5?B?aDZyNTNod2dvYWovMExPQmFXVVVmVTc4ZnNIbGVYblFBSUJjdGpWS2tUVE5VVUxa?=
 =?big5?B?OWpzcC9lcE1JKzlyQjNQMGNJY1dVaG9oTVQ1czhxN1BKNUFFNy9VV2dMK3Vyb2V4?=
 =?big5?B?TEZkQmFWNk5RUGh6Q0Q4dFRqb3dhQVU3bk9HUFo4a2hvTUN2L3BRRnJTNHNTM2Jl?=
 =?big5?B?dkFvVGNQSEdxblJGYUVzbUo4YXZvdnA3WFhVTWxTVE50cGdCZ3YvNXkvSldzTHN5?=
 =?big5?B?KzRhQkl3SU4yNEFyUkFkUHRKbjIycmgxODNGVUF5RXBiZDc2cUMrSStzODVIOTBG?=
 =?big5?B?S1dFQ25Td2FIWi9icFhPVTIraW9JLzV2aGpUZ25qK2FCSy9DcWVuRmRueVNDbjZs?=
 =?big5?B?Y0U0eURHZlpzbzBUZ1B0dDRyRjVLcWt3SzVtRHRHemRKaTZIR1Byak1mZ0FiWHdO?=
 =?big5?B?N2hwQUxmWHVqUkdIQ253c0pHbXZZTUcvTGpZZXAzSGtpTUk0OVh1RDQ1ZUhCWExS?=
 =?big5?B?a0NndUE3eVpwVkZvM2ozOEZ2YzZCd2N0UkxoV2JwQzlsc0tWc1BMTDQzTlBxRzZL?=
 =?big5?B?TGZVT28va090YS9lbU5YUlNYdEVOT3d4MzVDTzJHMSs3dTFnRFVySDhFQXJkNUZ1?=
 =?big5?B?ZlNqQ1I3Mlp1c2dqaUtTWE5mVGpSckphNnhyWFRwNVA4MUROYWxmOW9idmk1ZlpW?=
 =?big5?B?L3Y3SG9nblhobk9HQmo0UGVMdW1yc2tQTTlGUjYzRG5ieWdBRXFCU2o2VHYvRFNn?=
 =?big5?B?QzBzNi9qclZCd0M0N3dOYm1oVUVHT3BhK3ZTSlpjTzM2bHEvMGx3WlNWOERiS1pU?=
 =?big5?B?eEZEZGNuSjArbnV5ckdFZlpTZ1N2Z25IUmFRaGZtRnMrSERNb25RSzIwMTNKaEM1?=
 =?big5?B?d2xHL3BXQnlWdUVrSjNOeUdBbERRRnVXMXJjejV0a3RjTDMydWVCQmpLL3RsWURB?=
 =?big5?B?R0JlVk9mZGJrSEdhb0hyZU9KNGdYb1BoSFdVcjFvbGZHM2FkalovejY1NWRiRGQ2?=
 =?big5?B?cWFtWE96QlNyYVhSUWh3NmRZdkt2blMzVENtYWk0RzFYNG1TZ2FKbWtRMFNZbmtj?=
 =?big5?B?ZEZQQkZUeGo5NUlrSjBlbzBURjBWVjRzekV3VXA5SDkxWkhWL01PSnZHQzB1b0N3?=
 =?big5?B?UjdKT3lqUDRwUTV2ZGZIWWJRb0drTENOTk9jUlpZYTF3dVlvQWRkWUhEampudUZo?=
 =?big5?B?dmUzY1gyRWdTK3FUY0g1eGtGcUFjUm1BS3QvdFdWYTkzem5GRkRzSC9ZMHhYZUtR?=
 =?big5?B?VjVNcHJ2bEhqdDNJNUh0RnE5emd5OGdDV3BQZitkSDh3QktuN2pXMG1WNEFtampH?=
 =?big5?B?RmR6R29pdFA5ZllpRWlPaWpiWGtHVkdUUnZRckloWU9vN0cvakE4MkpYVU0vWXV4?=
 =?big5?B?TTJUTDRJUUNEQ05Cckloazg1TWNiRVNxS1dtSURNeHF2dWREKzViNVAyS1NxckRQ?=
 =?big5?B?akxSdXVRU0szei9GaWpUUlVYamNZRjFOQTcwb0gwNzhoWE5pa1IvUm5wZjBlaDdY?=
 =?big5?B?L0Q2c3BtM3Z3Yys5eVhEZ1FMaXZFQnc4dlVGVUlsVGl4Y08xaWpLTnlyTXRSUGls?=
 =?big5?B?SlNjZDBYUXN2NDFLMkJzT1lTNW5GQllvVTRoTWtvL2FyZGd3ckJGY2pPMExqQ1Ax?=
 =?big5?B?NVVPeUJMVVdxa0pRQkxBdlU1VkpFN0tIODdwMHZUZkVuZGU0WElURlNmNWtkbTI3?=
 =?big5?B?Wk9vTUVCWnI3TFVmZVEwdThoeUhxSWlQMkcwcmdhcmFoaU9DdGFIbnRva3RQc2Vn?=
 =?big5?B?OExsZkFsSWtHWVhYNU1xK01vOUFoYTIyaGlVOW9SVmJyQTcvS3hUem5XWVRMZC9p?=
 =?big5?B?K3ZhU1lIMXBBQkM0ZGRhZjQ3NkFUQT09?=
Content-Type: text/plain; charset="big5"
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a8a3b29-5ff6-42e7-ad21-08df60b3081b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 05:10:16.0356
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6ZcOXHn0tbGf0IelH/rXMP77+gKMATCdQ7MFNt2HnarhpgC6EcwcHdfiqkk/HxPVinav4SwkqnFUbTaR0K10YVKcTpbLahUNJmemRA6pZpU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB9248

SGkgV2lsbGlhbSwNCg0KPiA+ICsJcnRubF9sb2NrKCk7DQo+ID4gKwlkZXZfY2xvc2UobmV0ZGV2
KTsNCj4gPiArCXJ0bmxfdW5sb2NrKCk7DQo+ID4gKw0KPiA+ICAJaWYgKHByaXYtPm5kZXYpDQo+
ID4gIAkJbmNzaV91bnJlZ2lzdGVyX2Rldihwcml2LT5uZGV2KTsNCj4gPiAgCXVucmVnaXN0ZXJf
bmV0ZGV2KG5ldGRldik7DQo+IA0KPiBUaGVyZSBpcyBzdGlsbCBhIFVBRiB3aW5kb3cgYmV0d2Vl
biBydG5sX3VubG9jaygpIGFuZA0KPiB1bnJlZ2lzdGVyX25ldGRldigpIGhlcmUuIEJlY2F1c2Ug
cHJpdi0+bmRldiBzdGF5cyBub24tTlVMTCBhZnRlcg0KPiBydG5sX3VubG9jaygpLCBhIGNvbmN1
cnJlbnQgYGlwIGxpbmsgc2V0IHVwYCBjYW4gZW50ZXIgZnRnbWFjMTAwX29wZW4oKSBhbmQNCj4g
Y2FsbCBuY3NpX3N0YXJ0X2Rldihwcml2LT5uZGV2KSB3aGlsZSBvciBhZnRlciBuY3NpX3VucmVn
aXN0ZXJfZGV2KCkgZnJlZXMgaXQsDQo+IGFuZCB1bnJlZ2lzdGVyX25ldGRldigpIHdpbGwgdGhl
biBjbG9zZSB0aGUgaW50ZXJmYWNlIGFnYWluIGFuZCBjYWxsDQo+IG5jc2lfc3RvcF9kZXYocHJp
di0+bmRldikgb24gdGhlIGZyZWVkIHBvaW50ZXIuDQo+IA0KPiBUbyBjbG9zZSB0aGF0IHJhY2Us
IGRldGFjaCBwcml2LT5uZGV2IHdoaWxlIHN0aWxsIGhvbGRpbmcgcnRubF9sb2NrKCk6DQo+IA0K
PiAJc3RydWN0IG5jc2lfZGV2ICpuZGV2Ow0KPiANCj4gCXJ0bmxfbG9jaygpOw0KPiAJZGV2X2Ns
b3NlKG5ldGRldik7DQo+IAluZGV2ID0gcHJpdi0+bmRldjsNCj4gCXByaXYtPm5kZXYgPSBOVUxM
Ow0KPiAJcnRubF91bmxvY2soKTsNCj4gDQo+IAlpZiAobmRldikNCj4gCQluY3NpX3VucmVnaXN0
ZXJfZGV2KG5kZXYpOw0KPiAJdW5yZWdpc3Rlcl9uZXRkZXYobmV0ZGV2KTsNCj4gDQo+IFRoZW4g
cmVqZWN0IGZ0Z21hYzEwMF9vcGVuKCkgd2l0aCAtRU5PREVWIGlmIChwcml2LT51c2VfbmNzaQ0K
PiAmJiAhcHJpdi0+bmRldiksIGFuZCBndWFyZCB0aGUgbmNzaV9zdG9wX2RldigpIGNhbGwgaW4g
ZnRnbWFjMTAwX3N0b3AoKSB3aXRoDQo+IGBpZiAocHJpdi0+bmRldilgLg0KPiANCj4gSSBhbHNv
IGhhdmUgYSBwYXRjaCBmb3IgdGhpcyBzYW1lIGlzc3VlIHF1ZXVlZCBpbiBteSBmdGdtYWMxMDAg
UkZDDQo+IHNlcmllczoNCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbmV0ZGV2LzIwMjYxMjIw
MDgzOTAwLjEtMS13aWxsaWFtQHdrZW5uaW5ndG9uLmNvDQo+IG0vDQo+IA0KPiBJZiB5b3Ugc2Vu
ZCBhIHYyIHRhcmdldGluZyBuZXQgd2l0aCB0aGUgcHJpdi0+bmRldiBkZXRhY2ggdW5kZXINCj4g
cnRubF9sb2NrKCkgKGFuZCB0aGUgZGlzY292ZXJ5L3Rlc3RpbmcgY29udGV4dCBmcm9tIHRoZSBi
b3QgcmVwbHkpLCBJIGFtIGhhcHB5DQo+IHRvIGRyb3AgbWluZSBhbmQgcmViYXNlIG9uIHRvcCBv
ZiB5b3Vycy4NCg0KVGhhbmtzIGZvciBjYXRjaGluZyB0aGlzIKFYIHlvdSdyZSByaWdodCwgdGhl
cmUncyBzdGlsbCBhIHJhY2Ugd2luZG93DQphZnRlciBydG5sX3VubG9jaygpIGFuZCBiZWZvcmUg
bmNzaV91bnJlZ2lzdGVyX2RldigpL3VucmVnaXN0ZXJfbmV0ZGV2KCksDQp3aGVyZSBhIGNvbmN1
cnJlbnQgb3BlbigpIGNvdWxkIGhpdCBwcml2LT5uZGV2IGFmdGVyL3doaWxlIGl0J3MgYmVpbmcN
CmZyZWVkLg0KDQpJIHdlbnQgYW5kIGxvb2tlZCBhdCB5b3VyIHNlcmllcywgYW5kIHBhdGNoIDIv
NyAoIm5ldDogZnRnbWFjMTAwOg0KQ2xvc2UgbmV0ZGV2IGJlZm9yZSB1bnJlZ2lzdGVyaW5nIE5D
LVNJIGRldmljZSBvbiByZW1vdmUiKSBhbHJlYWR5DQpoYW5kbGVzIHRoaXMgY29ycmVjdGx5IKFY
IGRldGFjaGluZyBwcml2LT5uZGV2IHVuZGVyIHJ0bmxfbG9jaywNCnJlamVjdGluZyByZS1vcGVu
IHdpdGggLUVOT0RFViwgYW5kIHJlbGVhc2luZyBydG5sX2xvY2sgYmVmb3JlDQpuY3NpX3VucmVn
aXN0ZXJfZGV2KCkgdG8gYXZvaWQgdGhlIGRpc2FibGVfd29ya19zeW5jKCkgdnMNCm5jc2lfZGV2
X3dvcmsoKSBkZWFkbG9jay4NCg0KSSdsbCBkcm9wIG15IHBhdGNoIGluIGZhdm9yIG9mIHlvdXJz
LiBUaGFua3MgYWdhaW4gZm9yIHRoZSB0aG9yb3VnaA0KcmV2aWV3Lg0KDQpUaGFua3MsDQpKYWNr
eQ0KDQo=
