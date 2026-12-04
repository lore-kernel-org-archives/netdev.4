Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350318;
	b=hTogmBwqgMbBrp6vZmoNVkpwZ4sIxtLr2FIjH/qzttU0cN1WV2FA7R8YpPbZKl0DRTap
	 jCT3T2SJdsvEreyWbSxYT7dMEZ3GyoHtJKBQhDh9m7AshU1sVjKt6YLYirQS2Ce5jTePs
	 a5cPxZNbvz8GNQG4QzPCwnfKn0C2t6VmpkX+AvUsHznfMkhKfVf7NTPV7XmgUOV4hj69c
	 sEeG5Z0s3gn40qNQM3CGcT9ZXeBUvYqp4pASUOEXd7mKxhL0muNm1xoVCoB81GRYbPqGI
	 T5C6WneNmCjulNl93XmtGd4Odp7tcJic1ohSIirukeMZ4BRT827rEZUzUvm66rKZ4GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350318;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/ddzugcXIy9J/cIecw2F6hZ0rCQqIxvgGnARFUBMpfs=;
	b=I9G4R4kJs1Ikpfy43O+kfyD5PNtJJ5JBRI5srvSEqISETEXYsjDAUSmDuxRBsdSDYt7x
	 OQqhVsEttipwSwDCPWi9BHvbUZPaRnok+AXYyDUMPTljgtsvAZ0OFXs05YHom7N7bMwFR
	 6yYvz4fddLuodrrHTQAGpNfYV11MlaWtJd99FZAyr0lu5q1R8eDUbDaz5uCaVbLt3jcC5
	 13WoLgNpTvFfQOy46CKrUslnI6L4w/TSFYk69ANnRUdLTl8PxqYhd3g63p6/bTX9gc3+9
	 JQlqeog9ifORZJVoXrZVxEhqhghP2L+RWCKlNhZ93EIyEo9hIE0uWR3KXV1AuXpx4LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=sk8Qnqg5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.53
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013053.outbound.protection.outlook.com [52.101.83.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A497606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A497606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=sk8Qnqg5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E656wE+R9a9hVBf5n+cTcPMFtZlnBlQOjCB4KwzOqAPV1FuF64OKA2Vxi/ShptrpfLjohXAQYyiNPc503x5tFTj091SF1+DUdEoVq1WX/MJAYY8OmhlGRtqpliJp+oJiv6WnExv5m0ZsHcBx9O1Ii2SiJyOdMtw+mHTNiVajVrTv8BbB7FrKnrNZK6ZYemlLtduhWCT+7YHOo0KTpgvozAHAJxmbP6Y/kM5oP2Ahn2uZYsbXLMJtihaehqYs37LZZZXz0SAs2peo21T/ZwjX8wZxN2WRyd6XKua7HBFEyoVcxqD9V01Ub9OEbsDt7sIjXD9OfypvR5QUmLccNsH/7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ddzugcXIy9J/cIecw2F6hZ0rCQqIxvgGnARFUBMpfs=;
 b=AcmAAPTUJcUXtx33DBrk0Ae7VkHwFJcbx5n41K8lupUzvNlBWIyOVn0dG1tdAP7pmWIq5McVHD6G1mZB3mCohHgQyYn25gDOb8XkkGtFBleJyCO61ANtnY/W38l3iwK0bSvXzOGVluBuBqGZxK0hum/xx+5NdPfI5QWh2V0GYxGIJdSctatitn8YmSpUmGfa6M8hodOuW4iNNSnM7Y7kW6iyq0mHJCyyW+O/uUNGSgKXOHS8agrtuMFFvFpGXdnPEr+sVu3X7+rHcMAj3kXO0doSnc1lBNllIFRCMh2LW0Xsx4/BiB+j27BHkCQvU1oIrJCKXBdarx9zit9h+j3nbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ddzugcXIy9J/cIecw2F6hZ0rCQqIxvgGnARFUBMpfs=;
 b=sk8Qnqg5kp/c3CqKrKZNzK0p6PNyGlVGFKH9h6nsOO4MXGf9bCZUSMA+rCB8gmMZWyaSKx7VyQjEMj90ApWeSwqJj9jhEuwxl4Ztt/i4+cJ6XpgK9HWWe9md7Lk4q/V++cAVEUxpkniCDMYHGL0/0aGdtQV3JJt2RznkQU5ANVYB3uD4eUwdia92Hvn3Aa3JYT1BJfgSc6A6Ey0Zl5xz7HS0I3wY6ZVy2utEOw6dNXRh1j/ngIrPD8xbk0CrpnYBcH+hW+k79EBCJtLxXJOTUydcG5xQ5ccg7xD8idxk7Ri/10weyzfjnFAgsXdrIivHKl1Y8IzPTvaCr0x156A0rA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by PR3P189MB1051.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 02:11:54 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 02:11:54 +0000
From: Tung Nguyen <tung.quang.nguyen@est.tech>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	jmaloy@redhat.com,
	horms@kernel.org,
	tipc-discussion@lists.sourceforge.net,
	willemb@google.com,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH net] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Fri,  4 Dec 2026 09:11:13 +0700
Message-ID: <20261204021148.91313-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0030.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::8) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::23)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|PR3P189MB1051:EE_
X-MS-Office365-Filtering-Correlation-Id: 80e26ca8-bd24-48b5-f2bd-08df51abf7b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|10070799003|11063799006|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	6f4lwFI6G4SWLO4MktSyrcZCrIVq8QMIMTnYlneucnXz9Dql5um1/5yijZncXuc1Mu4CYjZnif3PMaBW6sjZIiqF5ZtUZxWsUL7FLAeX2wDG2vcIx6F3om0Poqd9+RDVmG8Igzxg8JIUpK20p313scU+LOF1BfA9eOIP2J59LTIyvDEtBJYHsWOksnXePMniwqB/RgLej+zYPpmd2QaHA6psHH0D0MrckWWNs/Y9FiG+BXTm3svoIWktIXkqnIzWhivNA7lBkiyU1cYTfHAYJ7P0BmxDhvA1NW9OjEIbk75LC7/IoEkPxwLt55BnqswLTBTCe5RViY/4AuWVfmVX+n00xmg7l4WzUsGJEVX9Tb2EBBV9LypY6zBRUUX56tlr3wCxqdBK85/4I5usbFvUSTDyZfsXUfAqdc7qTdNNLLerpvLs0LC6WMV1KtyYksmcQLlNMy2S6zT4xRXRXnexgb2NMhJtKBf4WPJuImVo59JFafhODuw3DGN8gm2LJNU6KlkP0JTMqyiGuHUAQZIso0V8DQQepGccMqEtHOYWyXvVfntzqllxxEGphiZ8jCy5UxmNehz+wW97d4NYBqwz2g0sY/Q57vOB83dp43YEo8Zg91+KrUXmeZdWSeTm/mqGX5yLaqW3p3aB3TjXDL9eQr6rJCV8SPN2vA9iDKlwc0w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(10070799003)(11063799006)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e4XPViSbb0xHkIhacqtj1Qv8fTVC/5MwYh5dog3k1DhNB46k9UDJ7otd4nTP?=
 =?us-ascii?Q?ijmcVglDfqPtqhQ0UtalISLdjPMnTWDIgZ4Gms0jqk1K8cq7/BA+PIbycicK?=
 =?us-ascii?Q?8E5+z3wdPPHjxIkgJbTOInusDiNgdc58gZIlTwzUf7qFpa09vDp7fwYirpFQ?=
 =?us-ascii?Q?cqVPwajjwPVO5s/1NcPaLJSNzBHNdhQcd1Sz82/vQmrFpE4l/RiyAZAhGfUn?=
 =?us-ascii?Q?r0voGmjLRq+uAvJBNj32GfA7kIpx8CvtEuwkhEyYRAOO8GIyUsT63KjKeLMQ?=
 =?us-ascii?Q?Yp1zavRMKk+Pdx5RwvnDD/hZNq2m3WDhbYp2zdhvVL/FEeF1/BrOy+aBpa6C?=
 =?us-ascii?Q?0w6xbfm/pYdW3SDg5nQsd6n5ex+E1OolFVxkrASMqA+TbF1YrTrgwLUkm9eG?=
 =?us-ascii?Q?q6ukm9wbhpPaoyNF7AiaG1agJMEXcdaR8m3sDFNMt1RXRrZnyw3C7TjfAaFc?=
 =?us-ascii?Q?CcRSaylvIoCIGFjgtLC+18MtpTnqZkokGS1FHpjFcuMudtRJGgVNymcej0SF?=
 =?us-ascii?Q?b74klqKLZOfxLI6lW7OVy6hc9uyj1Xrg5ECMo2upfKhSsg+v57bl436hON1R?=
 =?us-ascii?Q?B1iFHaIKRWaLEYJAUFph5pmXQ3vIlX+av04cBw02SYpt21X5hwp0MWaBJUqY?=
 =?us-ascii?Q?Zvn4OjmY+sQUmNs9mC98X+Fexd98SA13rxMXfDBK0AvFy+e5aCAomOYMqxV8?=
 =?us-ascii?Q?H5LwC/iuBkpUl4Il+OmPf2faI3dhlqMR1ZCVgSCbUEWTglKN7W7M2hKU1kmu?=
 =?us-ascii?Q?ZQwYVBZQxUuzOdMq9g8vB/24bpT3+y12mrc9BfwjFRU/nxVGPqY6S47NHD+U?=
 =?us-ascii?Q?qz/HCi9+v0cmsBlLQcBmjbYV6crdvQ74T6r7FAf5AISztOcKvCviPXbMdhoC?=
 =?us-ascii?Q?E+VT2mffapVEBcKzn0R9ME5K0ZFsuouFJb0g8ZJfndabZLx64OVer+j0pHPA?=
 =?us-ascii?Q?/Qp00ozS70/MYAaI4JidY8e8gD+AZC4cEor7Md4tocSA50ijF2BNVhRqtSge?=
 =?us-ascii?Q?BhPp1jTA0A6d6xMOCFy/tbRF6eFsAyBukMIrSWLDNMufXsRb1fLKFx5OS7ab?=
 =?us-ascii?Q?iwm+I8LJtdIGdtwRnHmAeW7IorRS8JcybaU/8ci3hMnWdVkiqRaEZqfps+JI?=
 =?us-ascii?Q?SYy4M9pJKBE7rCVD+Zv20+IxIP0GLuwptj7W9uuBQV5uYUBs6mLL7N0K2Kyl?=
 =?us-ascii?Q?wE3/LHD4xbjqNWgVaKiPMSSqGrUkRAV34kECw43yesNep8Us7Z4kVGLJlpQ0?=
 =?us-ascii?Q?vDaXWcu3tin7ZZG6ExP3/vv20qRNgCywWTNdNuAWCWsR0tdHtWKJOnCN+f+t?=
 =?us-ascii?Q?v9VDFqwOyeQTiQueJqzELHXOP3u/WcmqUMcULT23vnPF7Ex4eO89D2+OuICS?=
 =?us-ascii?Q?45VOSKlyn6Ph9vsaT721k/Jxws/Okm3qVlP38P60VLanxn/AEMmhWyIplbdG?=
 =?us-ascii?Q?OyeVN5b0Y9ALKG6dPITgXf1a23S/mE30nDoxDLy7wp0gVQjHMcUk8dLG1++j?=
 =?us-ascii?Q?kAxSSp8g3JDA899IRaAQAxrKPMRmoLAvvRJP9z2NBEIrcQfuMsmveSF0Fjdz?=
 =?us-ascii?Q?N1MGayzrmE/jbKVIuF9eI8bThG7s18zAGOpm8BXFF3ecKpmsu3qmqX5zYWBy?=
 =?us-ascii?Q?gT0sXRz+opjsW54EU4dUKbqAlqaluk1CKau34LscmBzyY8NuV/QjMlf8HaCj?=
 =?us-ascii?Q?qj8FA0QUq+QQDZaNEe7OZpijKd3FSRISgZ14W5nW3//4x2mZXi/Ao2Ptu+tZ?=
 =?us-ascii?Q?JiMV8/QQuqlTOlhb9WujVvS7kW4DtzFJEWiYxpwaaMFfunOZ1L3msmVz7dlm?=
X-MS-Exchange-AntiSpam-MessageData-1: c9v3bDJavV5Mnbm8A9H2n8joRs9lQuqOFTg=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 80e26ca8-bd24-48b5-f2bd-08df51abf7b2
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:11:54.7953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 59M5uJjGek5ZH8xavrAdNzJlqV4HfuHzSZSufujcfZJsYpQSyG7POBVzrmsYmYC/EIMm0qcbrHp1KFSgU4OzIa2cuyZhaunYKZK0MaGsh5Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3P189MB1051

If tipc_msg_reassemble() fails to allocate memory or
tipc_mcast_send_sync() fails to send a SYN message,
tipc_mcast_xmit() returns without freeing the SKBs in the
local queue.

This issue was found through code inspection.

Fix this by freeing the local queue before returning from
tipc_mcast_xmit().

Fixes: a853e4c6d084 ("tipc: introduce replicast as transport option for multicast")
Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")
Co-developed-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/bcast.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/tipc/bcast.c b/net/tipc/bcast.c
index 10d1ec593084..d95b3c62a2c9 100644
--- a/net/tipc/bcast.c
+++ b/net/tipc/bcast.c
@@ -424,8 +424,9 @@ int tipc_mcast_xmit(struct net *net, struct sk_buff_head *pkts,
 		tipc_sk_mcast_rcv(net, &localq, &inputq);
 	}
 exit:
-	/* This queue should normally be empty by now */
+	/* These queues should normally be empty by now */
 	__skb_queue_purge(pkts);
+	__skb_queue_purge(&localq);
 	return rc;
 }
 
-- 
2.53.0

