Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119513;
	b=y7jQfW4P6ap7eaiYGzVOzOC9KIMrl44IRm6DA6V5i5VN2ma95W6nyQ7pLnlAUZse+XXB
	 N5nvIPZJECnL6o9DMLFB9pjN3BBFNpJOUEQBCmMaLeNi7smo3ajx174zR6jab9F7ClRc9
	 xCzRhC/Pq+0zH/902Y7ky8CfFWZPONyVJfPWYeig8he92qbnxYgNDA1X/zoAZNOpu7NAp
	 fnWy6TeY0vrd+TbnKLpZXwCDXToFChYRI9Sc7EoGYXMMN5TkHcKXkoBLj/kItbDxKHKBP
	 iOM3cUEbJTY5EzDMSlYU9/DpA1WU6mxjsfcF+SRvf74LR9iYZYBdHLO3DpAp4AEUV3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119513;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Z7+gJdrgbtl5DK8bIlTcQ4itLvkY3Ri1dOGEy6vqhMw=;
	b=fuANRlFEMC4tAr2YQOOxIGVKYDNaH3VONAvhpA11q4ZMECM1RDbPvTrCmqtgzr54h6Q8
	 Sx1cug6SK48INmaZmpFaQERKQ+tL9DbI7msj1x0ABK1ZDc6+XO0cqgXlLyrWXaAQJILNu
	 dgY+5BFH+OKTEOd0fOiol2MdS0giY3CpDRg37OfwO1s1t78tEDvWb+X5xBi0G1hwz2b/L
	 EUG8q1opvCOyQSUYddwaZD8ON9mmkpiFhNS3cOwMbFBnBaM0NhwLwCv05QKG0E3rqZQt2
	 taX8tUL1d/rigRkEOjgOVXNwQAd4H1PFW8FaSLu1sdXFGJXm/2m+WWkOAs/vvDORlww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YmpVV9Zc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.21
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azolkn19010021.outbound.protection.outlook.com [52.103.12.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2A6606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YmpVV9Zc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FhE/oekhQrdgiB3uZ6/GBFGutW5YVV4WiWAccSULYjhJqNSS8CqQRlwk2q+zNt8YHq0UrsltKOdBN2LPNDyCJ1OoTfmy2BDBiBT+j8BiSaNTPRnlHaqrw0HDUqGPIVYqC5OIyQ1docp1dT+QPD1F0aerzT0K0lX7fwQYn9rrZSE6xzpQEL1bVm7NTAYm/GzEWQqFdjOPW+cxNzsRFWKhW584R6u3JgagHaKw6fqgrZ65k32o6EfNDfVCF3IEnc04fvGt0N21qpbG2Qfe4ekZjZFZrZRj8z7jR7ipGS5Ei7FDQRddgxnHF3LEgzEKtVHk1BQIdELVKbPy9Kev0tIVOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=Z7+gJdrgbtl5DK8bIlTcQ4itLvkY3Ri1dOGEy6vqhMw=;
 b=F4k56b/GJ168mfEMxLi22M6l0wF0Ax7RSRfWf2k54Sirk9LScTvvP8w9MkjL7WInF3xl7hAloMw6Vug3hVxCFdzkL32EoaKG24zPuIp30jLOZ2YwYofCLQFaPd1+29Qq9XmkDWDPWjzDeVfE5Uj0jV329FpmnQlwTpZB75sDwztCHhgOWEq8Rcow5ZEe9ozNGgckF4BQsDR+JmYbjSyU3leKJjjcYunIAgPj9kF1SXTT3byOSFWwfms4NqUANA5XkhpBeaJ/NP/gxsGL1qgkFUOTj0FudnZGeFMJYZbxgJaNIa4n0bdWS1U0TA3jybraOvwqCkF6ec5LbgisU0zL+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7+gJdrgbtl5DK8bIlTcQ4itLvkY3Ri1dOGEy6vqhMw=;
 b=YmpVV9ZcD0m6SigmII5iXc4Ardbk4p672a4TXncLukGkW1PLCk02Kdf0pwbK22OziGj7cy7CeDn+dZe+/7OxkeyGwREVnhetf3VVwRLsdOAXTmbO0t8P+ZwJUFvuRxrds+EX4aMNxHkIBtxQOtsOVCPWJ0SOwOWAsFDW3uZVVNx2z37pPs2o8uFc7ji9ojuUdGYZ7cD946bNk/sIlPy/LVx3/0gD4Ee6unjapYDf3+9I+pZ0gnUcgrBO9N6emxv4WWixyHGJtXsfjgiP+x27yWEK0MQ/Mm2A3dSnT58kTFQZTmUsKkzLJrisPgVkguZvdbnXbfpBg0er1mUdon5hSQ==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by CH3PR05MB10778.namprd05.prod.outlook.com
 (2603:10b6:610:205::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 24 Dec
 2026 13:38:31 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 13:38:31 +0000
From: Roi Levi <roeilev321_@outlook.com>
Date: Thu, 24 Dec 2026 15:38:13 +0200
Subject: [PATCH net] ethernet: enc28j60: don't read/write ethernet FCS as
 skb data
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <LV4PPF63A47B47AB88F09B6F905CE82DFC1DD26A@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFrxLeugETJEqvIlLMz2/9LlJJ0lIQ7
 96oyxmG2ZA5CWfc1YbEX8nyjhXMTYHmKb5YS6gM21hnrG01JXo85ad7F1rfBUdTR6j1mrjq8zQ
 gcsF4yfzxC1M5Htj3P1KIeqZwAAAA
X-Change-ID: 20261224-crc_fix-86d4b7d6ca7c
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Roi Levi <roeilev321_@outlook.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1749;
 i=roeilev321_@outlook.com; h=from:subject:message-id;
 bh=3unz5CPUxAkjX/8sO+yVR37xF59aRcdhlgyHyj8gkdQ=;
 b=owEBbQKS/ZANAwAKATIXy9B/tlUpAcsmYgBrLSBVjNG3hAd+5ihrRpuh+o49GQMvmHarweZcY
 DqoOb0Y/JyJAjMEAAEKAB0WIQSqi3nxdf5lP4zPhA0yF8vQf7ZVKQUCay0gVQAKCRAyF8vQf7ZV
 KSZPD/9tXVba7wYB1kMQPsmwXwrx5PidbSUpcnE7ikexTS5NQECHRxyXhzfzHEI/FVDKlv+drti
 jahtGaL+zD3i9pg+eNjIg5Go6SPR2Ai185Wa5fucOLOyZvK0a/a3mHjr2kzR9bjEX5Ko7PlBPfH
 Cw8UpF/73bjwh8Yk0fUXGcs3y01BsOgjXWZ1DLhY/DXmvRwuaMf1jy6l4+Lq3L/wpbjsOxq7FiV
 9WvpJQp+TZPIeBNBg6KkqKXJO2ioFOemwFVAJiv0dbW5G6jQDtfUrVPLtk+N1z7OOS4LGTZGHVp
 9JiTy717JkfW7LXupnC2Hm+FVDV1wcDB9RdU9/u+AJ/puBu0rjbchMgUhsHkjK41rUoN9Bcg9ul
 0U+6hLwh/dGtW7qrFBUfwwYmQvS9yP0lvdQa8rK6+BT0flU8chpL3izXZXwa6o1LkM2Jv8cxEH7
 nUxZf5qCcZpDxNrp9vMlUbQGcaKRm1zdEsV9fJf+9RLEovOdw305qZrROZIQCKMS4vBSUQu0SSW
 LFoeq51jm/PVrtsHJmer76CdtXH+E/L58o3tpSMJOs/SkAyIv4NoaQBojhlhc9C95TI5s4TrZUr
 agP/bCagrQ00AMPeHiZpPTMQ2d0QORiaoD+Xdfva2JQ4d81L6TXegQ0OkR9TuAYt1eSarRPq49K
 Oq5Qii6kpeiYSDw==
X-Developer-Key: i=roeilev321_@outlook.com; a=openpgp;
 fpr=99EBC610AD231A9101972BBB501BCC5F276528E9
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
 To LV4PPF63A47B47A.namprd05.prod.outlook.com (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID:
 <20261224-crc_fix-v1-1-7e15dca48ca1@outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|CH3PR05MB10778:EE_
X-MS-Office365-Filtering-Correlation-Id: edae559d-9d44-40c3-0ed3-08df61c332ef
X-MS-Exchange-SLBlob-MailProps:
	7qh87CJt6y1mqZO6407WRLxlypE3k+ejqhTDDF5DszjTzbTHXVuRbfCqZ7Dw3w7C7qcttd77HeNa8Rf3YUYh+XyhdDZhhBjZsJTdNDQ+fYoKSqh//Gz5NvGzrsjSJ0/ljPrbvtamMUtHtGeAdv/pAngtOJ9SpnikRtXEcOqbwupM/Pmq/G1B9gCIlP2vEKGtOWiNnQSlmwU3V+dMvJ0tc5026SMNd+stur6lINN9CyvJ/UcwthLXkwpaXEp8Rhz4JOfAaVzJGqZXrbyziGOTX8vOERqPYBhgISvzHoGAt0LcS0UpaR0URxmt6jOD3OFnavTmoUN2BatLFVmJgXnPksHuQP3nn+rm5xsALoCSc74mi6FgN3HYMTQgWaEyR5kFNYJgBgr+eXQMF0YiDK7VcW+F99C63dfxg7kZF5GJj3pnz7ccCOFQRGIrfHCFa1c6f3HNRMz+dWguDCJoUgZN08+GjjINNI9V+hU6EhGmtTj2KyV2xd1ZjVQxilF/emi2A/KQ9BbTIhSrKbMYKGbwAme6UDiDCahtoxQulRYaIjoApYx7CprljU9oMg0x/YQbA1f3Kf+eucj3q150hln41+TWkSIp1ker1z+K3856wfAFgkw2vjI29q57YL+RDK/ZKtTbX6SKY09wFwyzKowqdDBTcblUEffUvo7Az+Wa12h2MzCM5PnTCTFXfex4AhwW8Qgp3w6xsMEGX78gIEyXjD9FxhCVU1aQ6N9lgcV6a8J81q1Nue1QGoeFQFdotJgf
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|5062599005|5072599009|24021099003|261223233016899003|19110799012|260925184616899003|25010399006|51005399006|15080799012|23021999003|8060799015|3412199025|440099028|26104999009|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RlNaZjB3OXJnRHRidmkyeTdwcVRSVVNlbkZqYTI1NWU0T29UUkdtalQzMzVl?=
 =?utf-8?B?eWd5b3BMbmlwdXIxV1NJMDF0RnRDeEFZdzkrMXZ1Uzg4Vm12M1Z3UVlCSlh4?=
 =?utf-8?B?ZmpFYTloQUhOZ3AxeUNzaGgvbThXbzNoUW50ZnczeUtLQUdQOW1CUWNab0hW?=
 =?utf-8?B?aVFqSmJyYzNXdTB2ZmdCZ0Y1T1NnZmRoWjVZYUtPS2tJOVBORWNzUy9JNEhq?=
 =?utf-8?B?TnBtTWVyMVQrTHkvOWkyWi83LzBmbEFRZ3dYdUR5V0xVelBQbWx6N3U5Z3lF?=
 =?utf-8?B?Q3hlcEdBMHQ0bkEvWWdCUFoyNGE4Z29LMEJ2REZJaFg2NGtMQ2YrSUhpNkdW?=
 =?utf-8?B?QS9aT3VsN0V0UXExQ2grM1hnWmI5c2tRRTVrZUM1ODFNM2dQWW9PWWhpZStN?=
 =?utf-8?B?WDNzUzdvVzVkNUo4OHZLUjNCdFo3SU4vSHVWUkRGdHJTbGYvaXI5NlhhSkFF?=
 =?utf-8?B?MlNyN2dScTd1eHh1Y3VEV1BNL21DL3JaRjhrdVZUUkRyRFVEcElOK0puTHU1?=
 =?utf-8?B?V0ZsRjVQOUtwdjRDbTcvOUhqRnhVcFJHS0JjL1JIN1ZsTzFYWjZOb1FCR1pE?=
 =?utf-8?B?VTVTWUFDTWRnZVkrY1JpVWExSFJKZnkyUENEbmhFc2lYeFJYSXZOQjBhOWha?=
 =?utf-8?B?Ym5kZ0p4SjlCOFAyRnRNeW9BajRGbm4wQWpmbDJaVzFmcERDNy9YOElGWnpr?=
 =?utf-8?B?VUZaSmFwNzV1OXJ0WlJPY2kxeEg3elMwTnBmVnlodWhuK3ZtZFdNUzBickhU?=
 =?utf-8?B?TU1WQ3NyaVVNNzU1d1B6YXRKQU8vQUdOM25nM2FjMUVXeXhhcVRuUk1uREpB?=
 =?utf-8?B?QURXQlk4TEpDbUFKUXNRL2tLUlpOK3pjV3M4ek93NU15R3lWYjdYNUw1cVo4?=
 =?utf-8?B?bTNFdUsvSHQrQVJaVHBYMWphNGVkZlJJK2pDNzdFRmtqV1RHa2pnNElEeWZx?=
 =?utf-8?B?SFU3QlF4T3c1TnVBRGM0N1BBeDVCQXBMakJpWGZsV09VWDlBVis1eFVjQjZ6?=
 =?utf-8?B?ekRvSTI3b0hDcytmYzlSanlsSGVoc3VDeXVVZEhuT2R5TUhFVmdyaUtQVXRI?=
 =?utf-8?B?alFBQXk4YXJielFRNDNqUG14akNVMmtOOGlQdDExeVVISWFXOVduWXozeVBp?=
 =?utf-8?B?U1FoOE1GY3pta2tidzZNQTEzUFpBWExjcEJ1ZmRyTG91ckxUZkZKa2lGdEtY?=
 =?utf-8?B?a2hPaURyVDg0YzdDeHZxeStLTEl3UWt2Y01NbCtpQ2MvUzQvRFd2YmxvNWFj?=
 =?utf-8?B?SUFzczdmdDdubHdEMGdydHZkR256S1NMZmN2dy94bWllZk9lQ0xLNlV2TXk0?=
 =?utf-8?B?MlFYMTZWUE9CaEJLSm9ZRnlxaUd3dVl1eXdXVktpR1h2N2t0QnJxUmtTV1hR?=
 =?utf-8?B?NTZ4aFE0ejZ2ZXc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dllUU2IzVHh0Ukl3Ynl6SnE2QzhEM0xiZDRyRXRYT2hzSTE3MjNaTWdVVzVP?=
 =?utf-8?B?WWJhVmwyL29kZFUvZjdVUWxrdVhxUi9vRDNaM3VIbjI4M2gzcHRDSUI2SVJI?=
 =?utf-8?B?WmNHVnAwTFc2a2IwbU1vR3Y5RDVkRGVpK3dpRDZwVzBnY05peEpvbmpWazEz?=
 =?utf-8?B?V0JvK2lObmJzdU1oZ0xETkY2azNSdW14eXl4T3hJeGJVeHhRckFYS1NqcG5C?=
 =?utf-8?B?b0JwRXVJUkpCeUtnZHpkQ0xhOEZHVktxS1dnWForbXYxME9DU0lCWWFvNU1G?=
 =?utf-8?B?bTU2dUlyWWVHUEVPN0xETDJHTU9EYW0xN0Jydk41QTRBZ2F6KzZER2RjS2JY?=
 =?utf-8?B?YzcyMExSV2lWQ0JmcVBsT010SUlhSkFmK2lBQkZjOGM0UUt3MVVhSFhMeDZD?=
 =?utf-8?B?MzhGTFVkYWNucEtjNmtNSlN0YXJSSElKQmsvdExURTF4TzZTR0xOSWc2TE9E?=
 =?utf-8?B?eVlLZmJOZXRENGhhNTFMM3NldDZqUldRdDZxRGFaWWt1S3krb3N4dE1UamR6?=
 =?utf-8?B?NC9Qazl4N3FrQzRkNWVUR3JYY2lhS1NrYkNROHdLT3VpMXdKblBEdStTSEFa?=
 =?utf-8?B?MUhxUmNUU1Y3WVJFQ0pMYkNaR1R3SkVudGZ4cUNjTGptSWxjQ0dVVUo0QXdp?=
 =?utf-8?B?TTBwRHl0T3RaSXl2SnJkbmdOVEV2QzhDR0x5cmhZb200eGxBUXh2b244d0J2?=
 =?utf-8?B?WnBlQUc0Q0tpaml0Y1ZjVkFwWkdTNk1xaVBoV3Vwc1FBQWZRekNGczlZcFIw?=
 =?utf-8?B?QUM3ZEpaa1JOVTd0N3ptd0FPMG1kU2lhS3lYcGdsQWtuOTU4R0ZGWEwzZXQ1?=
 =?utf-8?B?RmJ2M09VYXFnSExBNkw4elZ5V2k5dGdjZ096ZHRaamczMG1wRXF4WllNbDhN?=
 =?utf-8?B?WjZkZnJJVFBucUtNWkRQN2RiV2RxYzNqeTR0ZThRZGhualpmMmNLbDMxNXZ0?=
 =?utf-8?B?dC9qY1BwNFB4VlZpS3k2Mlk4elAvQTlkSVlBNkRtOXRmUnZKWWpOL0pVMHQx?=
 =?utf-8?B?WEJCdkN2MlBDRTFpNGRCWmhESW1MU0swWVhnWk1YZEFzMnBFU1NCUUlCSStI?=
 =?utf-8?B?MTNvdmdBV0Y3UzNPLzBCaXAxZkxETDA3Q1N5dStsSHFBdXBrYU1CYVA2NWhu?=
 =?utf-8?B?djFZcm5wMnpKUWJnbEYwbkQvNTl5Z0hlZmpPemRQeWJ1UVN6azVRQ1JBZFBq?=
 =?utf-8?B?NzlQUm1kWkRQMHgzMFpTM0orMFNJMlBSd3BHck42MFptYncrejNoaCtFWS9m?=
 =?utf-8?B?Qk0rMHBjUlc4TE5wN3U2MEt1TkxtcmNUcW5oREZvVFFHdnBubzFOYndNNUUz?=
 =?utf-8?B?Vi9vVjBCM0d2a2s1WlR0ZmdsRHRYTG5KMkhXUDdDTkRhWU41R0cyaEdPQ0xa?=
 =?utf-8?B?TDJsMXFrNm4yRDdSSldrdlZ5N3dscGR2Z1ZDbC9FNUpjOFNUK3JpUmI5bEZD?=
 =?utf-8?B?cUxVNnBkUldXcmNZWjJYNWpFTFVWdTVkM3ZvK2hiMHF0ejY1clh3b1dxblR1?=
 =?utf-8?B?akJ5VWs4UmFickVRWW4rMk1qRHRYOVhjaTFwR0ZjbkpQSG1ZczBKOEl2eHBP?=
 =?utf-8?B?M3J1RDJoeXozQ0VsdjFuVWpoakt3M2lObG9kdjgxY2NxUTRpSlF2OVhBWUlQ?=
 =?utf-8?B?VS9EcGZ6M2Y3U2Jlb0Mya1pYWmFQMDFqdUVrU053WS9ZaksrMDZndUhQSUQ1?=
 =?utf-8?B?cXp5NmkyRS96NWxFMVM0T244VjJSNk5HclVkOUVLejlPdXFnL3dxRVpWMGdF?=
 =?utf-8?B?M3FRMWEzSHU1MjRGNy9keGptM1NMcWFnY2NMZEtnS1hIc1ZYQkx3bHJNU3V2?=
 =?utf-8?B?NWFRNFBmVWVCNGJzdUM4N3FPSDN1WUdxTjF3alFRN0wxcEJmVVdyVERycXRK?=
 =?utf-8?B?NFpCNkw2a3hwTUlwcG8zd3g2L2ZKVFZrVXdkQXBSOWh5R1ovdE1ibDJDdUoy?=
 =?utf-8?Q?VamPo+EI4nvtAeQ9AFxq42eX7CEm6jOg?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edae559d-9d44-40c3-0ed3-08df61c332ef
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 13:38:31.2604
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR05MB10778

enc28j60_hw_rx() prepares a packet for netif_rx(). To determine the length
of the packet it reads the Receive Status Vector of the packet received by
the hardware. After the packet length is read and saved in len, the path
calls netdev_alloc_skb() to allocate len(gth) size of packet.

However, according to the data sheet, the length field inside the rsv
includes the CRC/FCS fields of the packet. It doesn't need to be included
as part of the packet length forwarded to the network stack.

enc28j60_mem_read() is called with skb_put(skb, len) which reads len size
and puts the CRC as part of the data of the packet.

Note that I've put the subtraction of the len variable only after the
various validations of the packet, as MAX_FRAMELEN is set to MAMXFLL which
does include the CRC/FCS in its calculation.

Signed-off-by: Roi Levi <roeilev321_@outlook.com>
---
Compile tested only with defconfig, no hardware test was performed.
Found during code inspection.
---
 drivers/net/ethernet/microchip/enc28j60.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index 5266912fbfa4..6e37ccb1f916 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -957,6 +957,7 @@ static void enc28j60_hw_rx(struct net_device *ndev)
 		if (len > MAX_FRAMELEN)
 			ndev->stats.rx_over_errors++;
 	} else {
+		len -= ETH_FCS_LEN;
 		skb = netdev_alloc_skb(ndev, len + NET_IP_ALIGN);
 		if (!skb) {
 			if (netif_msg_rx_err(priv))

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261224-crc_fix-86d4b7d6ca7c

Best regards,
--  
Roi Levi <roeilev321_@outlook.com>

