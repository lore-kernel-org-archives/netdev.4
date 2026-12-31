Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798709009;
	b=GgY1lduyBbD6MGlpHzmd+rL5lGO/DeIqQzG+3NuuHZ7jIO509Cx9H7jsCP7GoaDIjBd5
	 ZwVTkPGeoYL0qvqjFX1MPs4D+YRO1vWMrOTsVX2y2x0a9lImYcsURG6oMpxrBjTHcrIik
	 Qoz+LtEKklX/BEPyGWuTlZt6rY/9H7v6QTEjndNPGl8WdQwMUMoXM1+DQIIyusuhfj8ZY
	 aeoS/ZAzhEyWyM9XeS1KabYK6RGABpMTz7OGw5pS0XLijJAD/n2NCPk3XDZZNwXJloWha
	 y2TC766MkmoWd48Q7GrIgHbOMKZWMSWHWTYCHx7g+1ppPbtU22SoyGhna0LoTdIuGpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709009;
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
	bh=1kxkrCh6JdYy6UU120ZCFW2CnmYS6pp+9xzf/rDjsWg=;
	b=ZPLKmOd4zFNPKioK2eoeD1gJ3FqGbCOnwxw4VNO195KxlkvZ92kQlENAixRFU+KCksvH
	 MIUkMD2zfhbvpLRt+4EqCNmhB7Efn2wyISRkBDY3niaH/vgpBFci250KBDgsaS0IIbGVu
	 D90zZqtx3F7jpNkJAs4fdwDZ1zbeCb0BdNqu2MtCayH92cSTUikIZ6Indc1vEp6GXKr6+
	 nCdQszT2zP0Mbf8tXvsP59/+DbZAxMmUU6X4yFQtdwZZlk784HNZIOSzkxEqu/ntrH6Gq
	 HT6Epv68+wRBkIlSsTfRAJAKKSg729w1QzkZm+Oj8AEIY64Tnly4EwX7LiLmH9tqTcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IS6fgvRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.7.21
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010021.outbound.protection.outlook.com [52.103.7.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CB7606A688
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CB7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IS6fgvRV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PnrChDze6484aK9VZg1rPzFTYkNHOXZzlJb4Z+xoTaZSpIik0Ugba+lZeTSBWyFrASalIpbbKEJ3xVj9inqh/3PDS2lWjlQu50VleilN6nmHjHalLVxAhbk3s0/HpsP5QD9eg9ESeEuXJbqW6L09WuI6FMc5Z9QsHVlfqdG8zryFVYETkpmvoDKGhycazn/Ur2bMeeozL3TeQ05Cd1jkVdlFMzkN6KncyNGBWjOBrwYB1CsoZqSWmIGNwi5QRgKrN/X2/oK9JLxyww5YdKW0OOVe1QVzZDm1bhKypDbvo9UzId4T+PtOGiQqQqb7XMTwtMbyrvL/ep2r4f9ZWHf7pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=1kxkrCh6JdYy6UU120ZCFW2CnmYS6pp+9xzf/rDjsWg=;
 b=v6/6JaxW1a6D1vXVlNHgcClOt2dyqMVTwApk905fwnp38WmKKihidjc7qVTo/IcBhSocwQtaZLMkmxnl4irgvKA19xVeu43UzwrYdp+A+LQBdHosU84g6a6jPjVAbdA5X0J1m5XNJ1MmnDbkj7ko8zsH+N0Kqejn7pp3EQvtOtwf0cnVaLjg1S6dzd0YIeXqCoSs43BrjSZoybP+DRD2Rl4D4kjRPb7mrBIEUvmkgZXtlqUODclrQmNZlfMOoNOG9MTim/b92QGTOs6uCvPtbHHXYyQbhOweE6bOZ3GYVZkF61qxjJYirtfi92Yqwgv9Wzx2NrTiSfvmEEviME782Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1kxkrCh6JdYy6UU120ZCFW2CnmYS6pp+9xzf/rDjsWg=;
 b=IS6fgvRVZpJVtG2XrpE7Zv9rkU+N+l+gEdSPG96MG36PWg3jdQR4xpHyQ08rQIqeNWtukwtnxHoB7xzf9u1szPmNpYA/PSmvfZxVc+DHdvABcrF+Iyc2wmcpciVEroRkqpBOa3qvjSHTtllsQl+CUKlYGkISF+CQNxaOrgvZ8qDx8XeXDEt0hBRJJbUYfHsv97Q9p8ncoI/ygDq7xDgsI2wV3VrkB89LMH0bzCKGbJzwNgptcARu3ydzlKTHy9x1guP9oCRN3+WVQ9Ble3BEXvJOIfog/2AG2WeLRNmBw9pga6N9xWENMnSsFwZ7Ha6XLpSBFoMqQQcKoqD23Jy7Ow==
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846) by MW4PR05MB8617.namprd05.prod.outlook.com
 (2603:10b6:303:120::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 31 Dec
 2026 09:23:27 +0000
Received: from LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb]) by LV4PPF63A47B47A.namprd05.prod.outlook.com
 ([fe80::4fde:af7:eb75:8cfb%8]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 09:23:27 +0000
From: Roi Levi <roeilev321_@outlook.com>
Date: Thu, 31 Dec 2026 11:23:11 +0200
Subject: [PATCH net v2] ethernet: enc28j60: fix overwrite of ETXND before
 retransmit during late collision
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <LV4PPF63A47B47AB9AE9259E9D55A824F7DDD2FA@LV4PPF63A47B47A.namprd05.prod.outlook.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12MvQ6CMBgAX4V8syVQSitOgsDkwORiHIAWqUpLy
 o8mhHcXcHO8y+Um6ISRooODNYERo+ykVgvgnQVlnau7QJIvDNjB1MWei/T4NqgouL8P3IA4jMO
 StkZU8rNtrqBED7ef7IbiIcp+HaxZZXSD+tqIfHueLyTLUuqFhEWEhX7CCKVp7DoEBwnzooCe4
 hiz8PgX2ipvWsMd326N5rYe+pfWT7vUDczzFzuOZ7HSAAAA
X-Change-ID: 20261231-ovwr-bbd58919407d
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Claudio Lanconelli <lanconelli.claudio@eptar.com>, 
 Jeff Garzik <jeff@garzik.org>, Daniel Machon <daniel.machon@microchip.com>, 
 =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: netdev@vger.kernel.org, Roi Levi <roeilev321_@outlook.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299;
 i=roeilev321_@outlook.com; h=from:subject:message-id;
 bh=8r5assXJ2SgxWWpWCkJzHdlYsNUOANaMoDXjtYJVjag=;
 b=owEBbQKS/ZANAwAKATIXy9B/tlUpAcsmYgBrNh8MpZctT5ynIqnxc/9QXuQPtiv77AT42lZTj
 NJFK4R2K6+JAjMEAAEKAB0WIQSqi3nxdf5lP4zPhA0yF8vQf7ZVKQUCazYfDAAKCRAyF8vQf7ZV
 KdRQD/0YE1aohGXVPN+lo2A4tb3NgruEg4Qw1DplQDjuFG54zNmal/rJadw9mQ6i5lqghLwuGFG
 Ygd0M9u0fZufs9774kIOvrWHlybiT0kRMm++waO7m9e/oD+h+5FNgr4PzGSEAOlYQ8P6gsEXIZG
 e+LaljtOaHkKpVd07BbKjlWT6aaWdEQiIRree0vrKLdZxOwuYk279NtX/BFekiq25+V0DkqnFg/
 I/1RnYzQ6OXX4cV1VE7jc+khGaNzR0VtkSbyYcvrgEkPKZz+PPPRfj8dp2XC1WaHAJjYmc0DQUw
 7CbuIF2qd+1MBw6vxoodewo/wllA+CJyt4qZKPDGpe60nJqMpSgfovpIVG5t+t62p7S6S4V7EZ2
 T1NGvPswQ5cS7LnTmzfgzBngneW/LCb9RZ0MNLZvrfUs4LS36PZvNIAbNR/7zrB2YkixF6zTXyW
 CseaxIUiSsBOb5B1coG2NLYgC1BNQiyKqFog1VXcySs/FZ+Sf8TmhpMypyd/haBAd/FNd68J4el
 PqwX6ZxDhKWYWeR27s5gYCK6vVXusRrwk3u1GpHPm39nCCMPzI6KDRkW7OFD+fXCySPRqECGYkU
 Ow+iCpvlDz5NB37XV3sIDUZ7w5AbKp8gdPw5x+o+C6XLm7njVpGRsfSoTgM+jeoU0Dpwc+56ems
 23DRu0hHjDTxArA==
X-Developer-Key: i=roeilev321_@outlook.com; a=openpgp;
 fpr=99EBC610AD231A9101972BBB501BCC5F276528E9
X-ClientProxiedBy: TL2P290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::18) To LV4PPF63A47B47A.namprd05.prod.outlook.com
 (2603:10b6:40f:fc02::846)
X-Microsoft-Original-Message-ID: <20261231-ovwr-v2-1-5a5060b50cd0@outlook.com>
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
X-MS-TrafficTypeDiagnostic: LV4PPF63A47B47A:EE_|MW4PR05MB8617:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f0038a4-6a8e-4f49-e428-08df671fb9d3
X-MS-Exchange-SLBlob-MailProps:
	AlkLxVwsndm0VyxXF8Qt58maZsxVls0aii5BMCJJ2xgrcZ7KAuMh8vGWSbTq8FQZgQ+4KjeWI5/TPe+XlYWCskgQGxghh91ZJmXD2wiS/RnXA2vuzeQSPpUZlWZfSSXQV4JXbx7ytA///rMSOX/sEB8ETdn5dKCYS+1bZj3opSihpiTIRfVzsqQLj2IjgJLRUcLgU9istrmxsE/lbw6sRiVUcjg3B68mrzIQKXEjAsOi4lRyUP0f8grCRfcEFDa8j5hXHL3mMrP2qBdrZ7X5gLVHXgkfS+IqyfMUH1MUPQw0wBI2YDagQkSx3SYMcYPFc5NfP8sg+xwqBw6dU3JMJtrp5Qvq09K6CjK8BMv6q/wNuSdmxsXjWKfb0iB7VgAZTh6xRk1dvdUtAdkpo5Z3MNXQz4RwA7/GOLrEvu2akttMPHcpRVpWMUYo07Zm8W5etGfWWBydurLPsugoQLTRx0lYUcbsqPwRaMRqI81N+B0SmCQdbnJb/aW+f933XX63FdSQ3JhB4tgqwYWGk8MuN0eKQTycpUvFRE7gUtHzrIAwAGUj5fmYF8fsOpY/wvxnvOdXpoDopiNlYy+ujpxKAzPzUhdeM6KTXVdocLEaR65Js4qg8UmcvJ+OYXBUoyhRs8GcZ9JjPmyZJQ7eKOA7gvSTs1Py2Xepg9LAC7gpgPoWq/DYDn+MMwzYM4LV/I8EoRpeG2vUruQlxj8HIo1GkiVuC6OpbrnhR9Q/x8P0pmrtzbqOT5XqkEGKAakd+QamufgkTeUH3SmtlU6HYzJBBXZ6zrTbYVT5
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|8060799015|19110799012|260925184616899003|25010399006|5062599005|23021999003|5072599009|15080799012|6090799003|24021099003|12121999013|261223233016899003|40105399003|1602099012|3412199025|26104999009|10035399007|440099028|4302099013|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Y3FZNURpTmhWWlYzM2FML0xteDVPeEwrRlBNR1RoV0hVekRsYndBNDNPUTcx?=
 =?utf-8?B?bWppd2tVM2lkZnAwUmJ6emJPbXJkZlJBaGVpSmZWVENWamRGc1FORThGQWI0?=
 =?utf-8?B?MjFKZ0xGM3FRRWRmbk5Lai9WMXQ2WUpuMm9WL3BVRXZmNERveDVYd0dmSWtL?=
 =?utf-8?B?M0Rqb0RVT3VveEtiTkM3cnlGeTNWZ1U5UElwOFNWSnh4SlhVRkNIaDF0cG54?=
 =?utf-8?B?YjhsMnh5SnExTDlzYXlGNDg4MjV5bUlWQnFha3M1VHlVcnV5WmY2K1VlNDhh?=
 =?utf-8?B?RXpNMXRtNjJxdWpMRU1UK0pqZE9GNnFKSEQ1eTBiWW1WYm5NcWF0V1RJQWJp?=
 =?utf-8?B?blk5WnJPS1FleXdrdXpJNUdIZXBpcUpsWVlCRmNEaEJsTlFRRVkyS0RVU2w4?=
 =?utf-8?B?ZXRlMjMyYWJOeGZnRVA3cTc0ZWZiN2tOWERNcW84VDZWR3Q0Ulp3WmIxUTd3?=
 =?utf-8?B?MnQwWnh5bTMyMTFhS1ZVRVE0K2t3emkrZU9RRllqSjhHT24zdThSZjBzeXJi?=
 =?utf-8?B?NlJsMmF0UWxQRXQ1MmFxNUJxRUJWcWVpRm9ZWXlCVmk5NCtuR0Jlc2xteCtn?=
 =?utf-8?B?YU5aZFlxaVptNTUvK29rbXExYjNKZ1lUS3N0WGZ6dThpdTFTUTBqeVZ0UmhJ?=
 =?utf-8?B?K0dzSnFjZUxvQmVZdGNlVjBxamRYa0ZEcUtYQml5dithZFJNUFR1U1pPTnRp?=
 =?utf-8?B?NitlQ2RIa1BSc1pDNFhRMEsxVEIwemFWYXJ4czNySGtDRFhiOXRhQUdtL1Z6?=
 =?utf-8?B?TTFoSnh4NlRHQ2FrYXZIZitJM1l0cG1RKzJFRnJNc21VWHNlT0lMZ1dHaXFQ?=
 =?utf-8?B?UkIrQ2ZyUXl4SmczbnRNZGtCNi8reEhNL3lxNHlsdWlHdW1JMC9sdUNnaStt?=
 =?utf-8?B?WUtCS2pYbk4waVk0M0VtTURGQnN6TEF3QnpvV1lkN3JwZ3dwQ29QSjVWSDBw?=
 =?utf-8?B?ejJoWVE5dmJDZTd6Si9DeXhVNjBIVEF5NU1kNnk0bi9pbWRGclhia0liTGNt?=
 =?utf-8?B?MzlsWkhnQ3FXelcwaEQwdjJ2RzVwZVB5RmpPd3dMV1JTOWFWTUZlTXZCT3Za?=
 =?utf-8?B?K2xoNnhpSVZpMGhDbkpPVXlUU3B3SkRlZVNXaXBwenFDdTdUS3JXL01kRUxr?=
 =?utf-8?B?WmF6bWNNdVJNTUhIQS8rbExHSDJTZWFaU0ViZWlNTVh2bTVJVUV6VStPcVJ3?=
 =?utf-8?B?ZUNya3hlb0lIWitBbmlSazBjb2hmWERrUHFqQzNVVTJob2xEMjdRQU1rSm1I?=
 =?utf-8?B?ZmEvbjZvczhVQUFIcUM1c3pTMmFzNldzK1ZLZnpSQTJnbEs5cC8xOVRmMmNO?=
 =?utf-8?B?dG95Yzgwek9YaWZXWGdSaTlDR0R6dngzRkdwK1U2aFB3clRIUXhMMmdINUtz?=
 =?utf-8?B?U2ZtZDBaYzI2d0EweHZqMHIxOUFqRlo2OFdwYnM2TTl0MFNhUmhsWDdwWlgy?=
 =?utf-8?B?STBublJ4Y2t0UHQyTXJDQW5zZFNkZjBhTWh6OS9UclVteDlyYjArQ1lNMTlO?=
 =?utf-8?Q?Ea5NG0=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NEpJSnBxeER2TFhzek1HQ2dWVis0djFhL2hKVzhWeTB4cmlGbmFWemNYem05?=
 =?utf-8?B?T0dXNW0wQy9HWmViVVpGRHJBOGlPRTYxZExheGhCZnp6V1J2Yi9WejhCSVRx?=
 =?utf-8?B?Y2tsTlQvNnVjV1F5d2hxb0pSTVh2ZUNWQmRCRExGUE1rUFdNNzdraGtIRHFu?=
 =?utf-8?B?dXVaOUhteEhvSlpSYmhSZDBPT2ZPdkd4d0FxK3FISm0xZ3F1ckZMdmt2VnJF?=
 =?utf-8?B?NlVJZGR0S3R6REJGV0pEOHR4Qko3eENBU2d6eWFhN2VDRXdoajlTSXkzdDZJ?=
 =?utf-8?B?RmVEaXVLbDA2dW82TGtEVDZoWVlyWWpkNWF6Um1BRGFFUFp6RDVhM1VEemhV?=
 =?utf-8?B?MUZxTzNkd1dSMEZqZnM5QjBzbGFCbXhjSHVYdnI0R1BScUs5bEVaQWVveWdj?=
 =?utf-8?B?aTViZTk4aHVONTlwdGtmODdDQmdOUU96amNOanJNMmlNQjBXYVFzWThoTVpE?=
 =?utf-8?B?MjRzSy91VnY3RDhvVFVidTUrbzJ3cnhXbW1ISVAvdDhsaUkwbG5hR2tXZlBF?=
 =?utf-8?B?OHhyY2RMQmdwbktUSjh6S1dTbzVSVkJSRlJvTTB6MHdzamg4OXN0bW1uQVJK?=
 =?utf-8?B?YUZkTk9NYlZQOVdISlJndHpQb2NadGxUdnlVSHVlOWVYSzl5VktoZGlKT0px?=
 =?utf-8?B?TDhBRnNrWGpuOFVhWUNlMUNGYnRvU04waU42NDYzQkRDSGcvWU9QOFJpVUN1?=
 =?utf-8?B?dXNMTkJrWmFlV0tKVXJNa01pa0hBL3J4bGg4a21UWmlEK0VTbndYWEFUOXY0?=
 =?utf-8?B?N3JFWGZrKzhOVFZUSFRBMUQ4b0NzSHVOMlJLUjNRRXIyZ281alFsSmpVeVpl?=
 =?utf-8?B?TmtFdVB4R3JwTFJOaEFkdE9vRm5hS3dzQzBvOWhGa0pVeGVQT1VQNWVYRVRM?=
 =?utf-8?B?SUgzV1VKOE1qb29QZWkzYm1WRkVqQ0JKLzdWRzNTTVpBVFYxTUhxeENsT1l4?=
 =?utf-8?B?ZmNtL0NITDR4elJYMWI3NXNna3V2eEFRM1BhRG1SdEViQ3NteGwzOFJQb24y?=
 =?utf-8?B?c3MyYXNlQ2c3Tm13UjQ5cGI1SE41dkxiMXVyeVduSWxBUHVTQXNWSjNuR0J4?=
 =?utf-8?B?c2dpRmo2RTBmTWpEUzBhd2Y4Mmk2NjROSjNLOHpLNGRYVGNHWVBsQTFSNlgw?=
 =?utf-8?B?WnJoYXlSZ1FuM0VGVG9BYlZ6YW5hdUJOWkRkM3JFYkl4UE5YSVVBN1haenVH?=
 =?utf-8?B?Q1VVNE5tVzBPZnZVZC96d0pIRHRFM01USzJGM01WSUJPZ2FiaVBYQTI0enB5?=
 =?utf-8?B?K0hpMC8zOHBSMEdwdTMrS2xLZUVNSVliN2FhOWl0QkZLM2tvN05Rdm9FNE00?=
 =?utf-8?B?MWR5M3VlZmNUOE9kT1JZNkFsYzBOR2QvcHNpM1VkdVl3eGxrM1loZFJxQnE4?=
 =?utf-8?B?bm9qaVgxa0FVVWhCK2h5U1RmZEpuYi9mcWxOa0NKcVp1bk4vNjZoNUZ0aERu?=
 =?utf-8?B?d1BudERySVBCTmx0S3N3dDhIa2NrSFRhME5xVzY4QU91ZFB1dnF5d0Y3NzAw?=
 =?utf-8?B?RDAvdkN6c1BBQ0hqT0grUC90MG80SFRWd0loU0FuZy9zMWFkTlAzQnhyUDgw?=
 =?utf-8?B?bXc0T0ZxNEdEVWt2YTlEVnR6WWo3QW9uNlZ4dDBmUXUvM3Q0YkN0aXNsOWc4?=
 =?utf-8?B?aVFFOC84ZHdLc1FqV05YOTVDZ012UUNNMzc0R2VleXk2UXpUOFoyZFhwQmpY?=
 =?utf-8?B?SzlxWW9BTTBRUkJNSFF5d0M3dkE2em1vaHdhSVRHU2p4VWs4THVFN2tOelhT?=
 =?utf-8?B?RGRlbTlIVlEvZ21tTVVlWjVGZlY5NlF1ellLZjRkTEdodVpPQjdhRXNsMWVt?=
 =?utf-8?B?bkJGM1lHVU9rVEdBZDVsRTgyVkppWXU3YnRRWmJFVEsrWnRpNVVDaUZyZWZU?=
 =?utf-8?B?dTJvU3ZoTEhZOTNSNTN2R09wVEUzTG85L1lZT2Q5NUlQcDdNRVVhdStZL05M?=
 =?utf-8?Q?0x0+XiJWqE+gEv2K3CGkI3Sb4Q7zlOyf?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f0038a4-6a8e-4f49-e428-08df671fb9d3
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF63A47B47A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:23:27.0896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR05MB8617

In enc28j60_irq(), in case of an EIR_TXERIF, the error handler attempts to
retransmit if the reason for abortion of the packet was late collision.

nolock_txfifo_init() is called before the retransmit and it overwrites the
previously written ETXND pointer which should point to the last byte of the
data payload of the packet to be retransmitted.

According to the data sheet, ETXND should be properly set before starting
the transmission process by setting the TXRTS bit, and the underlying
hardware depends on it to see where the packet's data ends.

Also, to reset the transmission logic, the data sheet only talks about
setting the TXRST bit and clearing it right after. There's no mention for
resetting the ETXND pointer back to its default configuration, so I assumed
it was safe to just remove it.

Note that ECON1_TXRTS fires without a call back to enc28j60_hw_tx(), so no
enc28j60_packet_write() adjustment is done.

This patch was compile tested only, no hardware test was performed. Found
during manual code inspection.

Fixes: 3ec9c11da033 ("add driver for enc28j60 ethernet chip")
Signed-off-by: Roi Levi <roeilev321_@outlook.com>
---
Changes in v2:
- Add Fixes tag
- Add CC list of Microchip authors
- Answer questions by series info bot
- Link to v1: https://lore.kernel.org/netdev/LV4PPF63A47B47A5E7466FD10429E73B96CDD27A@LV4PPF63A47B47A.namprd05.prod.outlook.com/
---
 drivers/net/ethernet/microchip/enc28j60.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/microchip/enc28j60.c b/drivers/net/ethernet/microchip/enc28j60.c
index 5266912fbfa4..f4c7849a1d0b 100644
--- a/drivers/net/ethernet/microchip/enc28j60.c
+++ b/drivers/net/ethernet/microchip/enc28j60.c
@@ -1185,7 +1185,6 @@ static irqreturn_t enc28j60_irq(int irq, void *dev_id)
 			mutex_lock(&priv->lock);
 			nolock_reg_bfset(priv, ECON1, ECON1_TXRST);
 			nolock_reg_bfclr(priv, ECON1, ECON1_TXRST);
-			nolock_txfifo_init(priv, TXSTART_INIT, TXEND_INIT);
 			mutex_unlock(&priv->lock);
 			/* Transmit Late collision check for retransmit */
 			if (TSV_GETBIT(tsv, TSV_TXLATECOLLISION)) {

---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-ovwr-bbd58919407d

Best regards,
--  
Roi Levi <roeilev321_@outlook.com>

