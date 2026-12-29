Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798551192;
	b=2T7vFexTMPASvCTlJ4Mb6IZPj6t97X/BwwjTMzD20O1uyHYh44iTIP2u5Yk6TXF4pkQz
	 tmOiEPCjpiut+ETHRSAbALGw7GrYghRNpS3UVkBSorTTlBHMDN9A7M/29Wa51FqJ/uP9Q
	 1Q3epZaVHGQQVJsU9urTi67uxxsWQI2FmvjvTNXlG17Zqxi7K/7CzM70q9Jra64OVNrC1
	 gCKsSvGbXQRHzT0tunizahjJkSS8gCnj7I27+ToNb5huhS+M+1QLxgh9s77Rp9D9SRc3J
	 dno/NXB6GDOGA0bJTAf2fiHKRYfslxKIwDxmozsut62oizLD+1CroVB6oSAXvFzzj+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551192;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/HIZ5fLg4sfqbgJILIPbQWvbrL2GBCmZC0sIFE05zJQ=;
	b=Von8UlJkK1EKpeVVvuVHVtTf+wXme2Sb8+bcXbOZuzGcn8nQZv2jZtuMRoCCeCAoEbG1
	 9D0Mmx1GK7hUwPHgF/Gf7CFjzdr/KjO8usZmEISlYnJwlFKpe3bjVpjZS3YjOUDq1sMQO
	 CTNpvsxoJ1V28v3cR5CjaS32w+72CAKuipPcXzVWJxOH5Zo1qR6Q4i2Zen10F9hSSec9u
	 6DIyzSO5vzvOSHCpqPg2j1kXbHFjmea5lHk2SMgzXMBvhJlpAkDrMkYtcphWj7/Q58NMs
	 YYKWpRqoUMr8IAQZ+4qA4hAriNLxTlFYjINGV3ifr0bZo487NT9Q0lSP1bDiOOre3vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IitNs4Yl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.84
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013084.outbound.protection.outlook.com [52.103.46.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4814D606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4814D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IitNs4Yl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CWi6H73CkYZbZSFkaZGAQSvjq8IeBCT6pwksv2ICBlWfwIbO4QY3pLWr4ZZxPyB36aiTcg3u2MhVjVqu4uTFF+l9MYoRqEWZjWmeRqYorGg5TznTna33dmcP6ykuIQJxeDADh5roO+oXyncAkHLmpPeV58IBecCd5ibXzTsEl+18jMn+ICA9Tr8EMvvqAs3vSrXCdL9b41gzhmps5b9QGtnQL9TJNPJxb6lteQGuiYrK166oG+WZxstNh51MffzfD8gaoRqdiwhA50PBfT0WkOaWWkFXKa07UJYNdVXmoLcj6yAeG2LQv42Fb5YfvXE+ARIY8Q0FBkovmAfp9sbzgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/HIZ5fLg4sfqbgJILIPbQWvbrL2GBCmZC0sIFE05zJQ=;
 b=hOFgQJh7GE7ZIG0cGF0emtH/slNLwiE5pPJCZkCgkbX0qzSu5ssAi3VU9ZK1RgwdvmjvdfI/MiDeQFuPfiOVIbNQj714oeAWNqkqIfTEXgVleExEyKejAscGvbrfGjI6lyy+zHZOhLLOsU1adC9L8KOmadQEMYA/DtnSU8Qyxj13yveP4QBXj5XldDkPpclrBZkI8JHUnGc9SUr7VwZ582eYjWoTOFGmpmEasUZk7UWS9BK3DFkOYDEjElpaEQ/Z5hIK6CB0lyqpL2gbXQI0mSvURAQGg2Igt+QIQsnqNgcBjJXB2bRdhYSLDn4iTJQYabU+10lXGwPBi3YP4PFTdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/HIZ5fLg4sfqbgJILIPbQWvbrL2GBCmZC0sIFE05zJQ=;
 b=IitNs4YlohFcohYSoxtIqtBDL8Lg8i/09jpbEQDMw5yV560aezN/JBUQ6zWDSlt3pVDOwXA3rICYNO0knI1FU8LaZUDJjn3yTcYdrCKucgV3l4I99CU34O7AU7CUz0ZPhUQxFBp7G478J7u0Gi549lne287Abj+h8kgxfwBCoCmoCvsrET/PxDXm2c2RZNNZqHnbEfRdtED/DmNTdSe1eCewtXC/oBvh6jcpPFKV0KnenMAabqcXPcsVa9VCnXqEOEeDQimWUnIssU4i0FZkrljC4vkFHVsfe23IVPVC74hIEdBtY91DZxGefVw6jSE/G1RkoHde9HPAU++7a8Lr3Q==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GV4P194MB201090.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec
 2026 13:33:09 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:33:08 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, Alexander Duyck <alexanderduyck@fb.com>, Brad Fitzpatrick
	<bradfitz@tailscale.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net] gre: set SKB_GSO_GRE_CSUM when completing GRO
Thread-Topic: [PATCH net] gre: set SKB_GSO_GRE_CSUM when completing GRO
Thread-Index: AQHdl5kkB+voHYaJNkS58YW0PCJyCQ==
Date: Tue, 29 Dec 2026 13:33:08 +0000
Message-ID:
 <DU4P194MB2971583E6918747FDAE2ED48A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261224-gre-gro-csum-v1-1-5c829728dafb@jamessawyer.co.uk>
 <179849878938.2435140.8491465395640622703@kernel.org>
In-Reply-To: <179849878938.2435140.8491465395640622703@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GV4P194MB201090:EE_
x-ms-publictraffictype: Email
client-request-id: ed976ae7-bb83-46e0-83a4-f4a715c4989a
request-id: 5d1598dc-cbae-44a5-efa9-08df65b046ff
x-ms-office365-filtering-correlation-id: 5d1598dc-cbae-44a5-efa9-08df65b046ff
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRxh7CZluqOXlYStIkcs3UbYPBHU4dZzq1a+88JCr4/7PvxPgIeEzUPsWoYyBNETbdK6b3R+CD9gUkQzJuh0VPoQ//K9uBFI8E5qo13CINk+gXmTuC8ddMWaXSHLGIoXN2dWuX4zD0k9zi6wov+bbsP+fwliDEkurbI5L7xlmQdlq5PDxEYMKUJgYk/vfKSBDk2pYkoOHtwiXKb5+xQiTHfvP04OlOcORyW7zTSdNyaL4aS2YRsP+Os3OgXTHdA/ga5Oj7FbdFdZ4JhisOkhbIPUPTRR/CSFa4DpsaJ+/Vr1lkFmnfMz4GNQYUKWVVlEfVcWPb1jDx9KfZVzdUmgOW8aE43ZKPW2ShYvjCt3mhm8eQpjrSxqR6t7kQ/XcULU8vyo4AXENwcSHXpGrf8zSuNubrZG2M3wjc2Tq72Os6IMR5DIJW2HjukhLIOu3kPz4L1jj8HKXZ/Xj5dqD/c/EIuGhWob6z7XAKFFeoMOucQ+bphl95libH+wYMSp9VAbWrnYXgRzDMx/1G3c9jLC0qBxzqcD6sUrvnG8RGWzUghlcPkbhW/ILqcokLfrVGIycdRbuTcCCw649D+SyykdTGnnpEFaFt1WSBiBRwE4kUVlfFKTYkScP/WWIeBxzrLLHxwqQOOChQgbGD9/a2ozZliZjX9WVThayAX1VFCXRFPpTwyY6jEUFuvo8kZpB3dQnhoNb9dSH1L9BHh68zjOlLEBIgGN3LGz6zha6BHm08Bg4=
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|8060799015|19110799012|31061999003|51005399006|261223233016899003|38102599003|15080799012|55001999006|37011999003|16051099003|12121999013|22091999003|25031999004|24121999003|24021099003|25010399006|4140399003|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?MnNXMGZ0TUx1dy9xcFlqNE5FajBCdTlEV3M5bEZWWWs4eHhmOGZCdFMweWtV?=
 =?utf-8?B?ejRKMVFBeklRNUU3MzVDZUt1czJZU0ZzbXp2d2t1cmtHY2tUTjNKbHpDN01Z?=
 =?utf-8?B?bXgwREdnelp0NFVnRmRHZzYrQ05TeDVjd0RrTXh6dll2S2U4ejNYbkhRdURr?=
 =?utf-8?B?TmFzMlBQajZiR1lCTFlzdXF5VktIVisrUzYvUDRJUGFzRnVEek44eVZjOGxp?=
 =?utf-8?B?SngyQTNzaHVCY2dIV1JkcnZRTHZESFBYSTd2UEFmQ2I5TlcwMHlXcGRtbkZE?=
 =?utf-8?B?RDNjeXhBMURLQmp1V2NkcDlRS3hTelhSVWkzbFRwZjR0SlRYV3pDU21pN2VO?=
 =?utf-8?B?ZkZHcVN6UjRBL1dMQXBsdTViZnd2YTM2eVF0RWtpSlZpRURZWmVweXJDN04x?=
 =?utf-8?B?UW8wdzcvRCt6YnRlRGlhOEcrbUJmUXZXNCt2TG9PcCswY2U1emdJbUdQaFpv?=
 =?utf-8?B?UHRNbnJGNE1nR3htdkE3SEVMMTJVQlNBNkhGNzhVaGtnMXIzVUlERkpQUFVC?=
 =?utf-8?B?cGF3dzZKYzQ4U0lOYXRpMC9ERVRLSGRjOHZIU0I3SmpxOHd2aGdNeityVHNI?=
 =?utf-8?B?Q093dlNlaTN5Q1V1NllpQnFZdXVRRU9hM3ZxaGErYTRyNUlGZ3lFNkpFZlZS?=
 =?utf-8?B?UXh3NHNGODlmNWdBbG0rSVhzV3ptTk5aVGduMjM1SmllS3NldjlVNjNNaytm?=
 =?utf-8?B?K0VsR3liNzI2RUZwaHdHOHY5a1RYaXZmZDRuNWZTRjJ2aXRvYjVsUGFXekJ5?=
 =?utf-8?B?ZU4yK3M3aUcralhOZGZ5dmpWVUQ4MWdiRzNadVBFN3hWa09WbTh6L3VpRW9v?=
 =?utf-8?B?dHhYN3JPNnBUNTR0eHlvUTh0OEVEWjdCUTJqdjdvU1J2Vmx5KytyR3Fkd29l?=
 =?utf-8?B?Nnd0U3JSSkI2dHQvdk5ncEVaWThBbW14cU5Sek85SjFnZXRQTmljRXJtMzM2?=
 =?utf-8?B?L0kxd3p4S2dqdlNNNmI3NkczQlNoN1BidlJaZHIzcHNManI4aTJnSFNXTDl2?=
 =?utf-8?B?WGM1bkY5Z0drZDVEYWg0M3NJc0RyT2lDMU9DWSt6MGpIVVdpc3lMUlRsTXpF?=
 =?utf-8?B?UXJWL21vdWl1Y2MxK2U3OHBEdWx1aVRJR2FTOHQzaXVTOXIrZitJNmlyK1Q5?=
 =?utf-8?B?UDUwcHRxS2h4eCtlRU53TWo3SlBoMllDaytvS045bUFSRzljbTlNVjBkMnI4?=
 =?utf-8?B?Qll6SDlqdmlQZkxBVWlTTDU3WU0veWtlYlNwcWI4eGpDb2w1YmErcFNzN1BO?=
 =?utf-8?B?YnBSeGRvOE0vd20reW9FSjRCb1U5c3dNaGpDWW9Oa0dWcVpLMTlmaHNNYmRS?=
 =?utf-8?B?S2M4Mkc2NzlsbUthYnI0bmxmaHNrQ2lZWVBKNmV3M1MyUVo4bjloMkNWQ2Nr?=
 =?utf-8?B?Y2RQWFpIeUZWbzBXY2FYdXZVWHJCNkF2T2gvTlVTQXV1Q1FoWGlHcmxRd2Ur?=
 =?utf-8?B?T3k2am9Od2VnVVFpbHRvaGN6aVJPWWpEZHlWSWxhbEIrblVoUDdrd3NTMDln?=
 =?utf-8?B?Q0E4WklPVmJrb2J4SG9oODdrL1hWTUpjSk5qVVgvZ01JNnJYakFKTWN3SjRN?=
 =?utf-8?Q?FBowhsA6NXLVOz0yMHJ/DCL7KZP0n7WVMFcIwhJjx6Kz6n?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bkZuZktYZkNVdEEwcU5ydk1GWTBGZVJONEc3bmdaTGZ3ZzNkRFN6SnpsZXRz?=
 =?utf-8?B?ak9Sb0NrS2NyNUsrcCttZE5STnNKemNTL3k5WkJTRjN5Vjdkc1JTQjEzcXFa?=
 =?utf-8?B?T1JJVHo0S1l0bExaS2hIZGZkSDBiY2lIa3pIM3J3WllmUytxc25TUU9FbmhM?=
 =?utf-8?B?TWtyRDRNUmJFU0N5Z2FCYloxbDM1Y1B4RUVYbXFmNm80VzB4aFlrMzA3MTI2?=
 =?utf-8?B?WDhNYlR5N1piWjNuK3E1N0VOYTNwbTRyYk93bDkyOXFaTGVMQ2VXYkFMVk9k?=
 =?utf-8?B?d0NseGU0RHBNTzI3Y0tadHVENlJuSXNZVE1NTzlNQkxjNjY4YTNHZjFRZk9t?=
 =?utf-8?B?eWh2R2tlSjI5MHVla1d0bmUzNHFLOEU1c2N1NUVROFcxZFFxc3NkNmdJOXNp?=
 =?utf-8?B?d1lvRVdxY1VQWmRHM1FhVWlqSDRwaVhLV21Pa0RhY1JrSTYwTE1SS29PMEdt?=
 =?utf-8?B?blk4QVlqTndhaHFkOGVGblBySit0eTBhcEVTWmxRb1Y1Z0xtVjZxWGo2YWY2?=
 =?utf-8?B?WlN4TUJUUTZKVzc2cUQyNjJxSzkwcy9lZzlWM1E0S0N1SFNvRU13MytUV1I5?=
 =?utf-8?B?clB0dlpwUmxRL0U1WUNlcVQxSDNkWE90U0dmVFh0VGpJV2JBZWh6NlFpVU9l?=
 =?utf-8?B?Q1RMZDB5QURhMjA0OVRMdHdpcmR5WDcyMm1QTHZQUEhsR3RpUUZpT0M3MHly?=
 =?utf-8?B?RW83UmRlSytydFJ5U2VKOWNtaHhaOVpLKzROb2JRaVp1LzF4clNQWWQ4SEhY?=
 =?utf-8?B?djYwbVVOYnRvTkpLa09oQlBuRWZublRnUHp3SmdBMXJnWnM3eEF3Nmp1dng0?=
 =?utf-8?B?TnpEQjNhc2d3RnVaVG9tOXEwcllUMytpa0VhOENzNlVCVkk1cFNKZ2hQaFJt?=
 =?utf-8?B?NUhmdWR2TzAyQVQ5d0RGUzEzaGNxa25Db0dIcW9RQ2RxRHhtanROMTZ0UzNn?=
 =?utf-8?B?a2RxTDZWR05HRDgzcWM0QWFYMmQwMkZ1UTBlRG1yNi92bXJHb3ZHcGRxbVJx?=
 =?utf-8?B?WjE2cVJhMk9EbmxUQVRteUNjOXU2eWY0RzZRR0YvT0hIUi9XQi91eW9iVFg5?=
 =?utf-8?B?RzZXb3RoMkRLZTBrSExOQTN0ODRRcUxHMW1tOHFROWdCVFV4YnNRTEFSSWpr?=
 =?utf-8?B?UmJQRlJSR1NCTWJiOU1xSFRQZUdSR1FBQVN5cExPNnNYNDg0TkM2WnFBclUy?=
 =?utf-8?B?b0ovalVHbW1IVkdsajBrQmkxV0FQWEtsd290VGRPYWVWTEtNenZMSzZQdkJV?=
 =?utf-8?B?NHo2QjBLSzUzZE1FNmVkb21qQ1pSVkNUTFFxbGF4TTJzelJVZ1BhWVFiRGpT?=
 =?utf-8?B?M1RyRnRySzI5RjBRMDRLbzQzY1RBOXQ4bE1HS0dxVVkvWVg0Vkp4Y0x2dU1q?=
 =?utf-8?B?ZWxGTEJXcitQZUNyVUxKcktjcTFORWQwMmdFY3Ntbnh2WE5QWnlmTzdXdUVH?=
 =?utf-8?B?aEdkRWhNQUovQWppNTVXVnlSR2oweTFSQWo2L1l5YlhUS2RNTUNleVd5ZUdL?=
 =?utf-8?B?dVJ4bGJJWkpSSXRyWGYwVzlVWHdmN1RiSFc3dFRwUTVwdG9tYzBULzAya1B5?=
 =?utf-8?B?SDk1RFhDb0NYRWZLYWtBU3FvNms5NEIxS0wybG9rcG5Bc015LzVHekhzTS9G?=
 =?utf-8?B?WkxnRi9ERDI1MjVCVU5pRkNHY0xSV21DZDhyMkN5RWZFUno1Nlp3b2M2dUhT?=
 =?utf-8?B?ZjZUZzd4NmxNcmw4S016aHZMQitMZXNQVkNhbTgzN2dvcnJoUjZWYjI2bU5j?=
 =?utf-8?B?bnBnUUhaVmovV1VSdjVZTTRJbWo3UmIwR3lIbHpDajVmVmg0MSs4eURrYlVO?=
 =?utf-8?B?VEhTRXprQyt0ZVRNdm1ZdUdVdGtvM3hOSlg0M2NIRElrWlZHcnVyUUgvSjJM?=
 =?utf-8?Q?mjAgSQZd0QUgz?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A0B1657EC62A7E4093A8FE42F53E55F0@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d1598dc-cbae-44a5-efa9-08df65b046ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:33:08.9329
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P194MB201090

T24gTW9uLCAyOCBEZWMgMjAyNiAyMjo1OTo0OSArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6DQo+IENhbiB0aGlzIGdpdmUgZXZlcnkgZnVsbC1zaXplZCBzZWdtZW50
IGEgd3JvbmcgR1JFIGNoZWNrc3VtIHdoZW4gdGhlIGlubmVyDQo+IHBhY2tldCBpcyBVRFAgKFNL
Ql9HU09fVURQX0w0KSBhbmQgdGhlIGVncmVzcyBOSUMgaGFzIE5FVElGX0ZfR1NPX0dSRV9DU1VN
IGluDQo+IGdzb19wYXJ0aWFsX2ZlYXR1cmVzLCBhcyBpY2UgYW5kIG1seDUgZG8/DQoNClllcy4g
SSBoYXZlIG5vIHN1Y2ggTklDLCBzbyBJIHRlc3RlZCB3aXRoIGEgZHVtbXkgbmV0ZGV2IHRoYXQg
YWR2ZXJ0aXNlcw0KTkVUSUZfRl9HU09fR1JFX0NTVU0gYW5kIHRoZSByZWxhdGVkIEdTTyBmZWF0
dXJlcyB0aGUgd2F5IGljZSBkb2VzLCBhbmQNCmNoZWNrcyB0aGUgR1JFIGNoZWNrc3VtIG9mIHRo
ZSBmaXJzdCBzZWdtZW50IHRoZSBoYXJkd2FyZSB3b3VsZCBzZW5kLg0KRm9yd2FyZGVkIHBhY2tl
dHMsIHJ4LXVkcC1ncm8tZm9yd2FyZGluZyBvbiwgNy40IGtlcm5lbDoNCg0KICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHY3LjQgICAgIHdpdGggdjEgICAgd2l0aCB2MSBhbmQgYSBmaXggaW4N
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdyZV9nc29f
c2VnbWVudCgpDQogIFRDUCwgZnVsbC1zaXplZCAgICAgICAgICAgZ29vZCAgICAgZ29vZCAgICAg
ICBnb29kDQogIFVEUCwgZnVsbC1zaXplZCAgICAgICAgICAgZ29vZCAgICAgYmFkICAgICAgICBn
b29kDQogIFVEUF9TRUdNRU5ULCBzZW50ICAgICAgICAgYmFkICAgICAgYmFkICAgICAgICBnb29k
DQogIGxvY2FsbHkgb3ZlciBHUkUNCg0KU28gdjEgYnJlYWtzIGEgY2FzZSB0aGF0IHdvcmtzIHRv
ZGF5LCBhbmQgaXQgbXVzdCBub3QgYmUgYXBwbGllZCBhcyBpdA0KaXMuIFRoZSBsYXN0IHJvdyBz
aG93cyB0aGF0IHRoZSBtaXNtYXRjaCBhbHJlYWR5IGV4aXN0cyB3aXRob3V0IHYxLg0KDQpUaGUg
Zml4IEkgdGVzdGVkIGxlYXZlcyBwYXJ0aWFsX2FkaiBhdCAwIGZvciBTS0JfR1NPX1VEUF9MNCwg
YmVjYXVzZQ0KX191ZHBfZ3NvX3NlZ21lbnQoKSBhbHJlYWR5IHVzZXMgYSBzaW5nbGUgTVNTIGlu
IHRoZSBjaGVja3N1bSBzZWVkLiB2Mg0Kd2lsbCBoYXZlIHRoYXQgYXMgcGF0Y2ggMS4gSSBkaWQg
bm90IGNoZWNrIHRoZSBpbm5lciBVRFAgY2hlY2tzdW0gdGhhdA0KaWNlX3RzbygpIHByb2R1Y2Vz
Lg0KDQo+IENvdWxkIHRoZSB0YWcgdXNlIHRoZSBmb3JtIGZyb20gc3RhYmxlLWtlcm5lbC1ydWxl
cy5yc3QNCg0KWWVzLiBJIGZvdW5kIGJhY2twb3J0cyBvZiBhYjViMjE5YTczNDAgZm9yIDYuMSBh
bmQgbGF0ZXIgb25seSwgc28gdjIgd2lsbA0KbGltaXQgdGhlIHN0YWJsZSB0YWcgdG8gdGhvc2Uu
DQoNCj4gZG9lcyBncmVfZ3JvX3JlY2VpdmUoKSBjb21wYXJlIHRoZSB3cm9uZyB3b3JkIHdoZW4g
Ym90aCBHUkVfS0VZIGFuZA0KPiBHUkVfQ1NVTSBhcmUgc2V0Pw0KDQpZZXMsIGZyb20gcmVhZGlu
ZyB0aGUgY29kZTogZ3JlX2J1aWxkX2hlYWRlcigpIHB1dHMgdGhlIGNoZWNrc3VtIGJlZm9yZQ0K
dGhlIGtleS4gSSB3aWxsIHNlbmQgYSBzZXBhcmF0ZSBwYXRjaCBmb3IgdGhhdC4NCg0KQW4gQUkg
YXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB3aXRoIHRoZSB0ZXN0aW5nLCB0aGUgYW5hbHlzaXMg
YW5kIHRoaXMNCm1haWwuDQoNClRoYW5rcywNCkphbWVzDQoNCnB3LWJvdDogY3INCg==
