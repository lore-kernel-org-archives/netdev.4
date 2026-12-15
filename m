Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797307213;
	b=s+FVYIjEf+TwPa6J8HdcnXCMnxI8cfXuqvuaYcrjxyddkJtGjvqbQtxmro13ren0yqsU
	 xU/D90g2HuWcrKaTGno03M0LO4j29ES2oPX8w0bkQWZbTJaQTclAqDCLsex5MUXC704ej
	 UxrfLIPOlcDu70Yq7NW4FLeSEO/z2m/kkD8wR4xlWCHSRUXFjtkELAzzXaizT89+T5p+d
	 qXbTWbUsP7D5jaom8IECZJwSjBfWA4PpSsxGaKX5r7HznGX2/C0KBOqd697F9ZahlIEEc
	 n3MFfu7Pn7Yh+/vdEv35fnjvca4bQL+EbLHv+YTOUh46/rIozia6TROKe10+PKa/tZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307213;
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
	bh=Q7pp/cY54VGFmUUm86NS2cHiDM0c18DJ+s21G+e7g1Y=;
	b=KejEGx3unUVvISb6lmE9lLn8JSuLExDQySimgPxItsPrysDtrOMzsK+vYCVunKfkmqZL
	 zdrRiYlSeFA0dKa7HTXQxqrhgE5UwqXuGizY7A/tVMFu4iubd6sPboqlSCX77G8SKdf+h
	 bC7OAW41HvPGSXjOKZbJSbUoxzQ2XdilHq7zylgfOgY6ZJVrZKsamUuzmrti3CtG2LwZt
	 8YFkyoUzaomWZqpNBXW+tjN1/lixTFrsxapOFgY1WPj4L5wfzT01RvZQPsMS2v80Zv9Pl
	 ElrCyr1CIQiyvsNkazx31RGgQ5TelyWMRfNRnyOF5HuqR8JNp9SVkarLjQusprcDFhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=f+lFW6Yb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.29
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011029.outbound.protection.outlook.com [40.107.130.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65543606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65543606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=f+lFW6Yb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nsoXwfWxii2DzVnJCbILZbOutIkfOj6GEhi8LHQReJkbvKEgyo2NcDbMsZdCDKyf3/dA54e9DaCvivuCpcM7p3ib1MPr9KDlNHYWOgrC29M6swMx8Q7ASrJy/49NC7jeL6d9R+C0NoD+VG2wfgo/78yHIQOL/xI3rUKBTQKTSCs/5h94BumJYuwA99F3G/qDnjkq68ZWoyTCakitQmGqm9bTPKa2snbp9jitd/XenpD11VNBeq/WNardYa+dENhpCBJ0zoivITFolgGlejP6TiRGGABOu8ydFd+mL5qNlgFJ/oS2G9RT90krAcIDZCOsBgYy+guSPlRLTK/Qx+RFTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q7pp/cY54VGFmUUm86NS2cHiDM0c18DJ+s21G+e7g1Y=;
 b=yDHGRWvvlehr+QLNbXfaDUiMX8YWezLX5WGpapvTiOublnpAMK7JsjxrpGQYecN49J9m0Egcfy4la5FL2lxD8D1whHc50zI7MlWaAVxc1vHnto2L04d7efadZ965jyRcBW7wkiDBox5rhDaQlJNIT0qXa5/NiOTaIxffzoFwoii4Vk17TvMXWloVcstqtB7t97BDOv8xvCWevjaic93WBaFO6kXsgjB5VbMiXeK5SR2rn1TP2rPN0fwasZb6mDRiBb/zHz0SZR8FnwwHRbgoxuhngxgYS09zDFNBeN6GHgt5J9ucxFKvMRuaTTR1m7dvzbaBYD4MSeHz7Ba1U2LwDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q7pp/cY54VGFmUUm86NS2cHiDM0c18DJ+s21G+e7g1Y=;
 b=f+lFW6YbZ7Ebyb8mOvAIYr3cbV4cohTWxWLZaOF/q6sjAytojl8Q5tgzOFZ1K0364/a8mi8/JCAenfhTuO5+R+oFDHXkgeD6k1+rtt4z9eQzxVwMCE3rc5vKRSYhj5t5QxxiqsUFw/2+BpgbwenTo0PWpDKZ0AW9kgQZXNxB1S/eU0/5shxt8JA0p4JP1ZG0Ni/303i76zUJFfhEvXNJmJyRlXtonrknnq/v+3bn0uDs8o271WbbNdkyBHhZK3Uy/ONfdHhCfcQJzc28JQbZh1euKes6D7iEnPDmCgFsbe9Kiwkd8rM4MsR8Jd7/chM051NoehtEnduCDT+Ydlz3lA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI1P18901MB0671.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 04:00:07 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 04:00:06 +0000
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
Subject: RE: [PATCH net-next] tipc: remove dangling link in cluster_scope list
 in tipc_service_delete()
Thread-Topic: [PATCH net-next] tipc: remove dangling link in cluster_scope
 list in tipc_service_delete()
Thread-Index: AQHdi2mVPXJ8tyfTeU6l2Y8Nu6HziLddXSGAgAAdBgA=
Date: Tue, 15 Dec 2026 04:00:06 +0000
Message-ID:
 <DU0P189MB2369AC3A4EE5DA9D9471B39DC65F2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261214012221.44583-1-tung.quang.nguyen@est.tech>
 <179730085357.3136.296018177827673176@kernel.org>
In-Reply-To: <179730085357.3136.296018177827673176@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|VI1P18901MB0671:EE_
x-ms-publictraffictype: Email
client-request-id: c9b32a4f-863f-437b-af08-51e1f593fed7
request-id: 1c739704-9e95-42da-6d9f-08df5a5fe79a
x-ms-office365-filtering-correlation-id: 1c739704-9e95-42da-6d9f-08df5a5fe79a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|56012099006|5023799004|11063799006|4143699003|6133799003|261009223027099003|3023799007|38070700021|22082099003|18002099003|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 FkZID4/TtjaJ3Nq8JFLUJGgqcMHgmPfUPWca7cnStcObNjso5Q/n8hC6VRgMFQ8HA9dgF6hwlwb/ciz88CBZkDYNrSNEP5Amgron+t+2IF6Sq1SshQz/nYxpqydgA4sPIO+3TjcTInZhxQrXgcRZ+QseTNkeN517/PsTKgAZzXdeAy9ZgbdHDQI0UX8hQOlYbXy8LDDxywfY0d3KVhT4p2y9m3bFtjaa95ckvMnqaXFbvQmE1HKeouMwSa9y5TqJr4ljP9PA2SwJdpKeok++fJtubiOxeeBNd9/jZi21jlYW65K9RLlAqh53O6I04rn6B//KdSzrG6VM68V1SsM/3bmSTVoeYudyoI9fSCTFVuYGBSTM9VXzWLLBuDs4o/wwN7DslbHQWeG7EGSA5maEfBKyw9bLBOVxZoQ1UP3oXUj5ARJmRnF/zhz13jT0oXCMaMLbHkP0cBxA2cOdmr9CGcko4+lDbYEUKdrAgb0+SY0o+LsJSrQ8SNybsle6u2bbtcyQb4PJaYfdJmyIJjhreIMh5TvCGn/PeYVt8Kv0uQGsHtKvSboGbpvozwqiSDa4apFevOjFcWtv0PM4fSmVktdELavOU/qtekG9+Br7zy2bgzfEaLZmDYDEuRZWCUrzOHivvfBlMtM7OG5Ynl6rNIM3QvNrMyixAzNfryq94h9OtpYKeOxS+ExgkkpaS31BTcAKjMbB6g8H7MFmh7hydP474e9SOqwKR4fcThPKoo0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(56012099006)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SmpjSjRmbms3Wm5VSmlTZ2tTdDByMjRrVzdnemVpbk9JNUQ3VkVLSzU3TnFK?=
 =?utf-8?B?TVdKVHlEQmc3Wll3bDl3bGZKZTlSTndvRytQNlI1WFlMeDRnaFBnYjk2dGVL?=
 =?utf-8?B?M09QRjRLTnZJVXZRQkZVRTlaUjNLNHlYTmtlYW1hUnU5SEY2R0pVblVOeE1j?=
 =?utf-8?B?Q1JPV2E5bjdlTVdFd1Q1bTZHMXM0K0QxMmlidy9PUnpkWFFlQnI0SkZVNGd4?=
 =?utf-8?B?TFhuK1ZseHovRXhEeCt1MDQ1RDJWY2RjMmxOTUVZUFJKMU9lclEwalRwYXFJ?=
 =?utf-8?B?V3NDSmdyKzg5SmdLeUZQMm9xbTlqU0Z6aWhtYjlxR1FUakdXY2JtOWhybDBm?=
 =?utf-8?B?ckEzU2xlZTZGYUtXUFB1elFhZWVvVTc5WElLL2IvdmJQWGU0Ly9iZ0p6Q1h1?=
 =?utf-8?B?aG5RWEwyc0wvKzB6Q2NlZ2hxY0Nua3RQY1NCZGlLc1pLZHR1K1lXbUhkOWtE?=
 =?utf-8?B?MjdEUkErQStwQXdtaE9IU0R4amIzRjgwNm1qUkNmWHBGRnUwR0JBcVNZMW1X?=
 =?utf-8?B?MzZwZ1V5NkxRVnNGZHVLYVU0UmlpdUJydE9mSWc3TU5wMExvNThQaGlTZHBx?=
 =?utf-8?B?S3plNUhleW5NTUpSeDhkQnlldzNHejF1NWI1R00zT1p0TEt2QWdKWGlFb0pS?=
 =?utf-8?B?TkpLSHlnZTFHOGFnUmxHTEdvV1p1UkVKanQrSVBTNmYrUFZvZ212Q2J4RVZD?=
 =?utf-8?B?N1dSSjBwUG51K1YrTjhBTzc5Ymh3Rjl1N3hYQUFIU1JsVm55bmxUTExhNWdH?=
 =?utf-8?B?Vk5QVlh4bnRVQlQvNkxKUWRMQzlQa2FwUXNidnFxaDh5a0tDK2F6SEhlUkN5?=
 =?utf-8?B?NS9ncFR2eHFXYkNWZXUweTJQaTlFMitwdDV2dGo1TU9OMURHbmYyaE42SWpO?=
 =?utf-8?B?WloxSUgzMVJxNUIxWXpIOWZyVGpZdGZ3VWNrUDMwWEc2UlRmdlBwUnU0REZ5?=
 =?utf-8?B?ejNXTGFKdTRFMUpKV3hrQi9DZWgydWp3NWdleVFzdDdFNy93S0QvczhLQTZ1?=
 =?utf-8?B?YUJMR1RqTUd2VllKdDFZYWU2TDBJUGV5ZXJSemVPdGVBWnNCeHFaRW1UaE5B?=
 =?utf-8?B?a2lXbmJTQTZKWTJwV0FOSWR2eGRCQ0JJNmd5TkxzR0Q3Vktjb21WcSs5QmU5?=
 =?utf-8?B?YlNsSE8vZkhkQjVvQzJWYTJQSHkvTGFsT0Q2TXBMeDJkRWhaSFJIMVFZOTZp?=
 =?utf-8?B?Q05YeWl5RlFncmV1QXQzKy80MGNLbEtwbXdmQ1Y4S1Bxd2lraHpxcWVDczFG?=
 =?utf-8?B?QlJiUlVaekNsdWJ6bTRsbmNlZXVUYWxRelB1OGI1alU3TG1aQ0tYNXJ6d2dp?=
 =?utf-8?B?bGNyOGRBR25QL2tNRTErZUJPMGZyN3lwQkNHN0lnQURhRWNJeFBQeHFaSFNn?=
 =?utf-8?B?Rjc4MWdvL1NYQU85aUV4b1ZrY0RYV0tTY2ZBVzZjWm9TNm0rVmhTTHFSM2RS?=
 =?utf-8?B?NGc0bkM4aDZRK3A1bGdXR1dKOVpLeURIRDFxTmhTd3dEQm1oajg5aWlKd1Yw?=
 =?utf-8?B?U2xwZGJvZXduSUlSOVMvVEJPUXhGMnZocHVHeEdkNjJIWERjOVQ3UENYcmg2?=
 =?utf-8?B?bDJsUlpPQmZHQWN2NWY2cVFFZURoQXkyWUF5T1NxN01WaWFXbGQzUXFRZGFI?=
 =?utf-8?B?SUUycG9iSTZua2Z2Wmc2aHhIUm9xZ3BnMk5uZzNma2QvOGVGdm9tZzEwMEZm?=
 =?utf-8?B?eEk2ZkFPaGwxNDBRZUJkU2ZWMWdKcVF1QlJxRmZZaENFdjJodXZLbGdGTjhQ?=
 =?utf-8?B?K1d6bkVSVTl2bURpd0VxdmtoMGRrOE94eXN1K09kRDFSbWZTVUZLK1ExT3U0?=
 =?utf-8?B?cE9RSFRxeTlLcFJRNy8wOEFFcHlSYVNxeldKQXl5S2JNUG9SaUR1YU4yQk1w?=
 =?utf-8?B?NWFtVTJucUZTK3IxU1NpV1NLek5nZWRvdFc2NXIxYmVaTHBNbUZBdXRkTDFl?=
 =?utf-8?B?WjhkeDJENEV0cXVFbXV4d0JFZFo0L0pUUFZVTzAwNnFYV0lKYjQ4c3dlUWF4?=
 =?utf-8?B?M1VJTW5LaDNwZWVFVmdHY0dDV0NNNHpvcDlNaTZtV045SkxEbGl6SWhkTXZq?=
 =?utf-8?B?MTdRNGpmK0lzemMvam5CaFZ0T0FxYTEwMEh2eHVhL3N3aXd0U2RRdForcnE0?=
 =?utf-8?B?YXZpcld5ajAyN0NybkRLaUdTd3pLdzNlb3E0NHlmWGxNa2pqSlUydU5yd0c5?=
 =?utf-8?B?cGVPdE9HV3hnM0FPdjlmTk81MGNybHlSTkt6emt3aDl6UzZDaTZwTS9KMW9t?=
 =?utf-8?B?Q0VJUXVnZ0xzWWVkaWtYc01mTG9KbmUwZEFKelhGb3ZIWDVQelFjZGZlRTEz?=
 =?utf-8?B?Q0Rob2x4ejM0dmFIKzJnQnA1bDlOZkNUdkRFZHdsRDZuajVPTXZtZz09?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c739704-9e95-42da-6d9f-08df5a5fe79a
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 04:00:06.3661
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mPaksEH8xMgAvg3tREiBFUl4gtR+lz4rwf6eJu7K2JhTDShTBrZY5C7N+HzrWx34jeciPdVvPUmbT3PG6P+QFyYC9SwCNkNJnp29igNDKks=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0671

PlN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0LW5leHRdIHRpcGM6IHJlbW92ZSBkYW5nbGluZyBsaW5r
IGluIGNsdXN0ZXJfc2NvcGUgbGlzdCBpbg0KPnRpcGNfc2VydmljZV9kZWxldGUoKQ0KPg0KPlRo
YW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDIg
cG90ZW50aWFsDQo+aXNzdWUocykgdG8gY29uc2lkZXIuDQo+DQo+Q3JpdGljYWw6IDAgwrcgSGln
aDogMCDCtyBNZWRpdW06IDEgwrcgTG93OiAxDQo+DQo+SWYgeW91IGJlbGlldmUgbm9uZSBvZiB0
aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRlLCBwbGVhc2UgcmVwbHkgdG8gZWFjaCBpc3N1ZSBvZg0K
Pk1lZGl1bSBzZXZlcml0eSBvciBoaWdoZXIgYW5kIGV4cGxhaW4gd2h5IHRoZSBBSSBpcyB3cm9u
Zy4NCj5JZiBhbnkgb2YgdGhlbSBhcmUgbGVnaXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVzcGlu
LCBwbGVhc2UgbGV0IHBhdGNod29yaw0KPmtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBh
cyBhIHNlcGFyYXRlIGxpbmUgYXQgdGhlIGVuZCBvZiB5b3VyIHJlcGx5IChvbmUNCj5zdWNoIHJl
cGx5IHBlciBzZXJpZXMgaXMgZW5vdWdoKS4NCj4NCj4tIFtNZWRpdW1dIFRoZSBuZXcgbGlzdF9k
ZWwoJnAtPmJpbmRpbmdfbm9kZSkgaW4gdGlwY19zZXJ2aWNlX2RlbGV0ZSgpDQo+ICAobmV0L3Rp
cGMvbmFtZV90YWJsZS5jKSB0YWtlcyB0aGUgc2VsZi1ub2RlIFRJUENfTk9ERV9TVEFUReKApg0K
Pi0gW0xvd10gVGhlIGNvbW1pdCBtZXNzYWdlIGNhbGxzIHRoaXMgYSBmaXggZm9yICdkYW5nbGlu
ZyBsaXN0IGVudHJpZXMnDQo+ICBpbiBudC0+Y2x1c3Rlcl9zY29wZSBidXQgbmFtZXMgbm8gY29u
c2VxdWVuY2UsIGFuZCB0aGUgY3VycmVudCBjb2Rl4oCmDQo+DQo+LS0NCj4NCj50aXBjOiByZW1v
dmUgZGFuZ2xpbmcgbGluayBpbiBjbHVzdGVyX3Njb3BlIGxpc3QgaW4gdGlwY19zZXJ2aWNlX2Rl
bGV0ZSgpDQo+DQo+VGhpcyBwYXRjaCBtYWtlcyB0aXBjX3NlcnZpY2VfZGVsZXRlKCkgdGFrZSB0
aGUgc2VsZi1ub2RlIFRJUENfTk9ERV9TVEFURQ0KPnB1YmxpY2F0aW9uIG9mZiBudC0+Y2x1c3Rl
cl9zY29wZSBiZWZvcmUgZnJlZWluZyBpdCB3aXRoIGtmcmVlX3JjdSgpLiBUaGUgY29tbWl0DQo+
bWVzc2FnZSBzYXlzIHRoYXQgd2l0aG91dCB0aGlzLCB0aGUgZW50cnkgaXMgbGVmdCBkYW5nbGlu
ZyBpbiB0aGUgY2x1c3Rlcl9zY29wZQ0KPmxpc3Qgd2hlbiB0aGUgbmFtZXNwYWNlIGlzIGRlc3Ry
b3llZC4NCj4NCj4+IC0gSG93ZXZlciwgY29kZSBpbnNwZWN0aW9uIHJldmVhbGVkIHRoYXQgdGlw
Y19zZXJ2aWNlX2RlbGV0ZSgpIGRvZXMgbm90DQo+PiAgIHJlbW92ZSBzZWxmLW5vZGUgVElQQ19O
T0RFX1NUQVRFIHB1YmxpY2F0aW9uIGZyb20gdGhlIGNsdXN0ZXJfc2NvcGUgbGlzdCwNCj4+ICAg
bGVhdmluZyBkYW5nbGluZyBsaXN0IGVudHJpZXM6DQo+DQo+W1NldmVyaXR5OiBMb3ddDQo+Q2Fu
IHRoZXNlIGRhbmdsaW5nIGVudHJpZXMgYWN0dWFsbHkgYmUgcmVhY2hlZD8NCj4NCj5UaGUgb25s
eSBjYWxsZXIgb2YgdGlwY19zZXJ2aWNlX2RlbGV0ZSgpIGlzIHRpcGNfbmFtZXRibF9zdG9wKCku
IFJpZ2h0IGFmdGVyIHRoZQ0KPnNlcnZpY2UgbG9vcCwgaXQgZnJlZXMgdGhlIHdob2xlIG5hbWUg
dGFibGUsIGluY2x1ZGluZyB0aGUgY2x1c3Rlcl9zY29wZSBsaXN0DQo+aGVhZDoNCj4NCj5uZXQv
dGlwYy9uYW1lX3RhYmxlLmM6dGlwY19uYW1ldGJsX3N0b3AoKSB7DQo+ICAgIC4uLg0KPglzcGlu
X3VubG9ja19iaCgmdG4tPm5hbWV0YmxfbG9jayk7DQo+DQo+CS8qIFRPRE86IGNsZWFyIHRuLT5u
YW1ldGJsLCBpbXBsZW1lbnQgcHJvcGVyIFJDVSBydWxlcyA/ICovDQo+CWtmcmVlX3JjdShudCwg
cmN1KTsNCj59DQo+DQo+T25seSB0d28gZnVuY3Rpb25zIHdhbGsgY2x1c3Rlcl9zY29wZTogdGlw
Y19uYW1lZF9yZWluaXQoKSBhbmQNCj50aXBjX25hbWVkX25vZGVfdXAoKS4NCj4NCj50aXBjX25h
bWVkX3JlaW5pdCgpIHJ1bnMgdW5kZXIgdG4tPm5hbWV0YmxfbG9jay4gSXQgaXMgb25seSByZWFj
aGVkIHRocm91Z2gNCj50aXBjX25ldF9maW5hbGl6ZSgpLCBhbmQgdGlwY19leGl0X25ldCgpIGZs
dXNoZXMgdGhhdCB3b3JrIHdpdGgNCj5jYW5jZWxfd29ya19zeW5jKCZ0bi0+d29yaykgYmVmb3Jl
IGNhbGxpbmcgdGlwY19uYW1ldGJsX3N0b3AoKS4NCj4NCj5JZiB0aXBjX25hbWVkX25vZGVfdXAo
KSByYW4gYWZ0ZXIgdGhpcyBwb2ludCwgaXQgd291bGQgYmUgdXNpbmcgYSBmcmVlZCBudCBpbg0K
PmFueSBjYXNlLg0KPg0KPlRoZSBjb21taXQgbWVzc2FnZSBuYW1lcyBubyBmYWlsdXJlIG1vZGUg
KHVzZS1hZnRlci1mcmVlLCBsaXN0IGNvcnJ1cHRpb24sIGENCj5DT05GSUdfREVCVUdfTElTVCBz
cGxhdCksIGFuZCB0aGVyZSBpcyBubyBGaXhlczogdGFnLiBDb3VsZCBpdCBzYXkgd2hldGhlcg0K
PnRoaXMgaXMgZGVmZW5zaXZlIGNsZWFudXAsIGEgZml4IGZvciBhIHJlYWNoYWJsZSBidWcsIG9y
IGdyb3VuZHdvcmsgZm9yIGxhdGVyDQo+Y2hhbmdlcyB0aGF0IGtlZXAgdGhlIHRhYmxlIGFsaXZl
PyBUaGF0IHdvdWxkIG1ha2UgdGhlIHBhdGNoIGVhc2llciB0byBjbGFzc2lmeQ0KPmZvciBzdGFi
bGUuDQoNCkkgd2lsbCBhZGQgImRlZmVuc2l2ZSBjbGVhbnVwIiB0byB0aGUgY2hhbmdlbG9nLg0K
DQo+DQo+PiBkaWZmIC0tZ2l0IGEvbmV0L3RpcGMvbmFtZV90YWJsZS5jIGIvbmV0L3RpcGMvbmFt
ZV90YWJsZS5jIGluZGV4DQo+PiA2ZmRhMzZhYjE3NjY5Li43M2IwMzJiYTJmOGQwIDEwMDY0NA0K
Pj4gLS0tIGEvbmV0L3RpcGMvbmFtZV90YWJsZS5jDQo+PiArKysgYi9uZXQvdGlwYy9uYW1lX3Rh
YmxlLmMNCj4NCj5bIC4uLiBdDQo+DQo+PiBAQCAtOTQxLDYgKzk0MiwxMyBAQCBzdGF0aWMgdm9p
ZCB0aXBjX3NlcnZpY2VfZGVsZXRlKHN0cnVjdCBuZXQgKm5ldCwgc3RydWN0DQo+dGlwY19zZXJ2
aWNlICpzYykNCj4+ICAJcmJ0cmVlX3Bvc3RvcmRlcl9mb3JfZWFjaF9lbnRyeV9zYWZlKHNyLCB0
bXByLCAmc2MtPnJhbmdlcywNCj50cmVlX25vZGUpIHsNCj4+ICAJCWxpc3RfZm9yX2VhY2hfZW50
cnlfc2FmZShwLCB0bXAsICZzci0+YWxsX3B1YmwsIGFsbF9wdWJsKSB7DQo+PiAgCQkJdGlwY19z
ZXJ2aWNlX3JlbW92ZV9wdWJsKHNyLCAmcC0+c2ssIHAtPmtleSk7DQo+PiArCQkJaWYgKHAtPnNy
LnR5cGUgPT0gVElQQ19OT0RFX1NUQVRFICYmDQo+PiArCQkJICAgIHAtPnNyLmxvd2VyID09IHRu
LT5ub2RlX2FkZHIgJiYNCj4+ICsJCQkgICAgcC0+c3IudXBwZXIgPT0gdG4tPm5vZGVfYWRkciAm
Jg0KPj4gKwkJCSAgICBwLT5rZXkgPT0gdG4tPm5vZGVfYWRkciAmJg0KPj4gKwkJCSAgICBwLT5z
ay5yZWYgPT0gMCAmJiBwLT5zay5ub2RlID09IHRuLT5ub2RlX2FkZHIpDQo+PiArCQkJCWxpc3Rf
ZGVsKCZwLT5iaW5kaW5nX25vZGUpOw0KPg0KPltTZXZlcml0eTogTWVkaXVtXQ0KPlNob3VsZCB0
aGlzIGxpc3RfZGVsKCkgYmUgZG9uZSB1bmRlciBudC0+Y2x1c3Rlcl9zY29wZV9sb2NrPw0KPg0K
PlRoZSBrZXJuZWwtZG9jIGZvciBzdHJ1Y3QgbmFtZV90YWJsZSBpbiBuYW1lX3RhYmxlLmggc2F5
czoNCj4NCj4gKiBAY2x1c3Rlcl9zY29wZV9sb2NrOiBsb2NrIGZvciBhY2Nlc3NpbmcgQGNsdXN0
ZXJfc2NvcGUNCj4NCj5Cb3RoIG90aGVyIHdyaXRlcnMgb2YgdGhlIGxpc3QgdGFrZSB0aGlzIGxv
Y2suIEZvciBleGFtcGxlOg0KPg0KPm5ldC90aXBjL25hbWVfZGlzdHIuYzp0aXBjX25hbWVkX3dp
dGhkcmF3KCkgew0KPiAgICAuLi4NCj4Jd3JpdGVfbG9ja19iaCgmbnQtPmNsdXN0ZXJfc2NvcGVf
bG9jayk7DQo+CWxpc3RfZGVsKCZwLT5iaW5kaW5nX25vZGUpOw0KPgl3cml0ZV91bmxvY2tfYmgo
Jm50LT5jbHVzdGVyX3Njb3BlX2xvY2spOw0KPiAgICAuLi4NCj59DQo+DQo+QXQgdGhpcyBwb2lu
dCwgb25seSB0bi0+bmFtZXRibF9sb2NrICh0YWtlbiBieSB0aXBjX25hbWV0Ymxfc3RvcCgpKSBh
bmQNCj5zYy0+bG9jayBhcmUgaGVsZC4NCj4NCj50aXBjX25hbWVkX25vZGVfdXAoKSBkcm9wcyB0
bi0+bmFtZXRibF9sb2NrIGJlZm9yZSB3YWxraW5nIHRoZSBsaXN0LCBhbmQNCj5ob2xkcyBvbmx5
IHRoZSByZWFkIGxvY2sgZHVyaW5nIHRoZSB3YWxrOg0KPg0KPm5ldC90aXBjL25hbWVfZGlzdHIu
Yzp0aXBjX25hbWVkX25vZGVfdXAoKSB7DQo+ICAgIC4uLg0KPglzcGluX3VubG9ja19iaCgmdG4t
Pm5hbWV0YmxfbG9jayk7DQo+DQo+CXJlYWRfbG9ja19iaCgmbnQtPmNsdXN0ZXJfc2NvcGVfbG9j
ayk7DQo+CW5hbWVkX2Rpc3RyaWJ1dGUobmV0LCAmaGVhZCwgZG5vZGUsICZudC0+Y2x1c3Rlcl9z
Y29wZSwgc2Vxbm8pOw0KPiAgICAuLi4NCj59DQo+DQo+dGlwY19ub2RlX3dyaXRlX3VubG9jaygp
IGNhbGxzIGl0IGFmdGVyIHJlbGVhc2luZyBuLT5sb2NrLiBOb3RoaW5nIGluDQo+dGlwY19leGl0
X25ldCgpIHdhaXRzIGZvciBjYWxsZXJzIHRoYXQgYXJlIGFscmVhZHkgcnVubmluZy4NCj4NCj5D
b3VsZCBhIHdhbGtlciByYWNlIHdpdGggdGVhcmRvd24gbGlrZSB0aGlzPw0KPg0KPkNQVTEgKGxp
bmsgdXAsIHNvZnRpcnEpDQo+dGlwY19ub2RlX3dyaXRlX3VubG9jaygpDQo+ICB0aXBjX25hbWVk
X25vZGVfdXAoKQ0KPiAgICByZWFkX2xvY2tfYmgoJm50LT5jbHVzdGVyX3Njb3BlX2xvY2spDQo+
ICAgIG5hbWVkX2Rpc3RyaWJ1dGUoKQ0KPiAgICAgIHB1YmwgPSBmaXJzdCBlbnRyeSBvbiBjbHVz
dGVyX3Njb3BlDQo+DQo+Q1BVMg0KPnRpcGNfZXhpdF9uZXQoKQ0KPiAgdGlwY19uYW1ldGJsX3N0
b3AoKQ0KPiAgICB0aXBjX3NlcnZpY2VfZGVsZXRlKCkNCj4gICAgICBsaXN0X2RlbCgmcC0+Ymlu
ZGluZ19ub2RlKSAgICAvKiBuZXh0ID0gTElTVF9QT0lTT04xICovDQo+DQo+Q1BVMQ0KPiAgICAg
IGxpc3RfbmV4dF9lbnRyeShwdWJsKSBsb2FkcyBMSVNUX1BPSVNPTjENCj4gICAgICBwdWJsX3Rv
X2l0ZW0oKSBkZXJlZmVyZW5jZXMgdGhlIHBvaXNvbmVkIGVudHJ5DQo+DQo+QmVmb3JlIHRoaXMg
cGF0Y2gsIHN1Y2ggYSB3YWxrZXIgY291bGQgb25seSBzZWUgYSBzdGFsZSBlbnRyeS4gVGhhdCBl
bnRyeSBzdGF5ZWQNCj52YWxpZCwgYmVjYXVzZSB0aGUgcHVibGljYXRpb24gaXMgZnJlZWQgd2l0
aCBrZnJlZV9yY3UoKS4gV2l0aCB0aGlzIHBhdGNoLCB0aGUNCj53YWxrZXIgY2FuIGZvbGxvdyBM
SVNUX1BPSVNPTjEgaW5zdGVhZC4NCj4NCj5Xb3VsZCB3cmFwcGluZyB0aGUgbGlzdF9kZWwoKSBp
biB3cml0ZV9sb2NrX2JoKCZudC0+Y2x1c3Rlcl9zY29wZV9sb2NrKSBhbmQNCj53cml0ZV91bmxv
Y2tfYmgoKSwgdGhlIHNhbWUgd2F5IHRpcGNfbmFtZWRfd2l0aGRyYXcoKSBkb2VzLCBjbG9zZSB0
aGlzDQo+d2luZG93Pw0KDQpZZXMsIEkgd2lsbCBhZGQgd3JpdGUgbG9jayBiZWZvcmUgY2FsbGlu
ZyBsaXN0X2RlbCgpLg0KDQotLS0NCnB3LWJvdDogY3INCg==
