Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796613038;
	b=gTN+bawK1YzT7Y+tUvgGucFPAjj2sN7YZCxa6ZIFEikoxuNFamHHQxVvtZz6UUEQa5ad
	 JFpu0ryKjcMKuycl4angUtMyiVROPyqgPhL/g7AW1Ex6LAeyvCeLAhjrJS0VNKrpd2M5L
	 up6WgJHbTkKAIZ/FMOeFI/Lo97C1iBvoTfICV6K4fE8iTQzt0N0XUpidJo7b4L3H/g6h0
	 hcJf2cGhhmPEDBExxUHbH41crGxMXj1TWmM68wK0vpg3vCjKEcrmjX6T3iTGseFhue+YE
	 26duOKi3pu/+pr6T/Pgfu3ykvqvAxRFQBIY3bvnM2iafmN9cuJ6cDAt856MO3yKoTIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=u1idZmrPKulZvM9l4QlFgT+m5txD961ELvOPIDBVXsk=;
	b=nqi8ZC3wjMAnQiQNJwkClDLD+7XU/ceSBaQQm6N7pmftxaR+0/gSGkFfu0WstlQilqWD
	 NeQtdfKgjyjbiPrf6cdwtX+Zy1WP49k4QBKPY/OrK34AoMHZX+nTl4dY3S+/gKGim2ufU
	 QR8ebgiCbU8lM4t5QnBpDgc2FyhvMWRuACcoQeOzUd3GL5DpKDdQPPwU0v4MP/Uo2mzN+
	 PrWshxAln6rnY/a7VusmwOGWFmAfvSkcIhej+l7neV4VWQ9Sq+qtKpq6PAUR/YK6DzSBe
	 lLZDhfZTHn0i6ALtbsSQa2v4md0KqKLQ/QUuhMDhrWNuHr2Tod8wHwxrYDe83L7g2BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=0qklKjs3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.63
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011063.outbound.protection.outlook.com [52.101.70.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9381F606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9381F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=0qklKjs3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PIYyIpLIj4QEen3Dgh4CDUgI6gUMNuSjQyRnohJSg2J9aOhp8U9EPEcVLPhrxKg3buFe+vwrhr7TUBTNUAajEzbRx2E50qtnZgsfP2sE1Gc5UzvSz3dml2XhXN3ubl+ibJtLJO016uevV+MxGiVlRgF0yzRNwqzsKjjXRcQlK1dNyXh5FoQIMtJWY9UFn+0GWpalFUc1pFr5jMp5UYdHPRsLPTixdlcOY5FveMOLuWpu7b0AIaMRrC4wnPB69HG9C/wZouS9eAuWis+RTwN2GokZZ+emkKsffFwRReLdXo2gwfs7l27Fb1NM8ciaQ/vWMsIjmP5kt3JoMO3Bk5IYXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u1idZmrPKulZvM9l4QlFgT+m5txD961ELvOPIDBVXsk=;
 b=dHvOXTtttM0lE5BW16+QylDiC0DBWmWr2hz6Yh5sZ7Ga/V96C7nMAInFBVWVJvDreff9jSzFu1WrHRIcX43YI2bvHCzAOgGxc1scg20lP+763576+wHVSGuu0bYPYy0Jkypaxvkt+p8tEPqZhdRswJWQRLQfhNwEX/vZLdu7pu87RStFt7+9WWCW+bnNiTvr30rLyMaKHX/WhHItObSyk46vz0sb2yWwjzE1dU18pPbYNB1O7LOom7mwxslttL2iW4YurrLta/7GQc3KyIhq0Ht54SFp68oQhdgX6CzVXnS4tR48M/PcbhiKYb8N/hfNc7LZwDWUQzf74sYlXZ223A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u1idZmrPKulZvM9l4QlFgT+m5txD961ELvOPIDBVXsk=;
 b=0qklKjs3Jpjjwm3YhL9TGu413Khf7/OpBH6YPJ99E02V2U+CJptjfoGxJacQXHnGh0VGj5+vx4XYR94VBO5y4xNJ8R9OG2F8D9XcauFmV0RRgyfBDCebz+UReskXZLuwsU7vKKEZjc424Sv3ZxjRRHgnEIeWzKLkMKek8wMbo2zZPWSqYFxQmqp3csXBwt29t8eS7RtX231lh7AdnrrSzLp/yL+usx+eTWaDJAkM5Ck8BBIpGjsk7m13bMY6yKHbJyE/6JaSzyAJ5EaPLwLt13o29qP/HjMHYEYFqq6fHzCQ4ei4VbykGmyoXgJZGNGdNDzop0murG86wXXGctjpew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by GVXP189MB2030.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 03:10:32 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 03:10:32 +0000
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
Subject: [PATCH net v2] tipc: fix memory leak on error path in tipc_mcast_xmit()
Date: Mon,  7 Dec 2026 10:10:16 +0700
Message-ID: <20261207031024.18775-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0243.apcprd06.prod.outlook.com
 (2603:1096:4:c8::19) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|GVXP189MB2030:EE_
X-MS-PublicTrafficType: Email
client-request-id: 87bfb8a4-ac0d-4c15-a0a3-f7caec7301a4
request-id: 17b25958-328a-4a32-a52d-08df540fa769
X-MS-Office365-Filtering-Correlation-Id: 17b25958-328a-4a32-a52d-08df540fa769
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	gRNN46u4VfCso5+n7N87UQeZgfh3xRSQmV7aX8PKor12tf35ec1cXJ3AsCSAU+44uQN9Y3bi/Cs3e/2muzZV67KdRdlkFwYHV4dMjuF+ZguZFx23i7qAPioTHqZdBK7eHxaltFoOPPPesTTJ5l1WCCfH0xB7CvlugueGox1aed0++k3VIZcuuyDcx51I19qRW6zUxfsPDRMljA9iGHzdSvqCaCrHPewxAcU2Jw/k7t+I3cEbx6iar1L3fuDODKSdtJ7QQ7InIOTnTUMZYu1Zzf3B7xKo7qDT9wrbvTrFvX/cpDlsppkRZYrFFt32iwGue9qjoAxnFv+hxPA0phgLzs+Yj6CK1meEOtj1bUSd6tzdxPGlpTNhaA2zsXzIoWY8ze1K6qC5Ax96JEOJkim9BDS5ovs0UcJBnxSkdQAKoleuGpjz97Pp1DrHKUV64eK1iScI/Y34lb7nxoK4Bi3K4YiZE4zHprYuqk4iU3rx8JG94HygE8WAA1rC7mtiwH5Ja9VsaD5fdAwwY+BJPbdJCO3URstNiHVONjcLT1wJklt112NvH6rt9gRb9gHN1xzlAfNV45kUgmX80NfH5zrTXfu7slkZvXk2V50xcucYE4enaT9+1w1jpeQro5TIfeP5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tGydMXKHORxrdYX5ZKCZesgfYRg5Mrkl/pm0/HDxdWwpuYh9mWjqEfF7R01T?=
 =?us-ascii?Q?aHKzRjLi3DYyyTgv4CpKfzoY+E+qWFzMPnrhjB007TnJ45WVcsrhFerfNroM?=
 =?us-ascii?Q?8kzty4SXyjESwQmgYTgWuWbTe2qQyzRsOnKzEw3VwLzs26OVG+Ge2ZK4EcZY?=
 =?us-ascii?Q?iNiXniX2kJ+nHcmxqEZ00IyocMPS2E97LLUcdqwxW36TmXKvee6cEnXyFPrN?=
 =?us-ascii?Q?qTyxOTIUSz80h7Og68N5+LYHoZmm17dWzhLe/e8dwhNx2N30SRV/78dYu6A7?=
 =?us-ascii?Q?/11bNmT998DdM5u/o5JVgQwEkfh1v49Kn9XiEUd0jX5Zq5n47Vy9MDrtEg24?=
 =?us-ascii?Q?/9b+8KnTzstupi08pe+JjWbbueDm3pWP92NSkdg9JuDqhZ2hitHB1442Y0Uk?=
 =?us-ascii?Q?AWZ7N5NDC7oZ6u8S424kbV2aqd41KdV1/FiegtSNOuFA0tWGv6wxKwFJ9bK8?=
 =?us-ascii?Q?XWop78IGavGGQSIWKZ7JATbt24QRqKbDAzVEG1hifmVblMiby6T87RWNK1ew?=
 =?us-ascii?Q?vDDvPdSUu+KCh/c+75dsZPy0bB9XOMSczPD7Bj8L7kl0ah4IO3EX0UQvTt7q?=
 =?us-ascii?Q?4C6O6kIr8R1xMVIeLopA026WhbZeDEPiVQssx+cEIkvm98k9ponq3P5y63IT?=
 =?us-ascii?Q?jta8nslcDHtlEGFwgmV6L73yk2sBMVpD1pzvv3yVUPEfsIDWk47Qo7Gm6SHu?=
 =?us-ascii?Q?0/BQA5QreBoZOpgb55pIJ5XlnT/nx0Fh6bPi5kM65wgaHkKbMACwleC0KEdv?=
 =?us-ascii?Q?MIULhpGhhtgILukGG0ApERydaYo02/IkvvUfkUiifvpq45KlpdFrh8eFzyhB?=
 =?us-ascii?Q?om7yRckroM0t1z8tDyX/p71Jf4+iZCnTEmxV5ZyY6yJ+y4ijuXjzRjOSGTIe?=
 =?us-ascii?Q?OBRyaf2AtvY16uHvJ5ZstMzCENTGAocJKuK8hGDi8VA2WqI9qQj6NfXnxM2d?=
 =?us-ascii?Q?PK30sCkyI1aHotSp0idTJdztdyN9XYn1OPD79SVtAuC1i9idaSJyt5ATNgdl?=
 =?us-ascii?Q?a+1SkROG26aVqJ80jRA+FPpzsyhWul/vCp9pQGKbi1BUy7JDkw7iwSRcH0oL?=
 =?us-ascii?Q?p3TQILI+B255XyWGbmqX2B+WVGxoIgkBBWbPXlEtfLbk0ZgbB4nExL2zY9Wb?=
 =?us-ascii?Q?ttLgs8l4JQr4HTy3zf1SGyxCLhvV4yf9yLgZUyzWefSshvIGbRprydZh9l4x?=
 =?us-ascii?Q?n3zt0T38+eifzHsADUoyh9v78GM7aNTpoX1mCshYbKpc389lv8idDuhGLWfs?=
 =?us-ascii?Q?f5eDmKxRePZ/MvuE1gml/8qGS5k+Alzhe/sofL5bNRy4FimSsvoRRdT+CO3C?=
 =?us-ascii?Q?ZHQhOResAaoPZZUQeTw8Umav6qeAUC5a9ugXdMsUUDVtNgeJ0hdkVN+Ybda2?=
 =?us-ascii?Q?mort2Vv74C9xfj5iuBF9azc/Ybe6B5k207qKooC3vIAQxRoCH1Zr3HTXQvTp?=
 =?us-ascii?Q?R0oBEc2C8/WMcUHNLuvGhcWlr8L/hnyFRXVW3aVxETqx/I6PEhcBImNKzOoU?=
 =?us-ascii?Q?68k7QgU/bryNi/LfLiVdRrVEz6n2qSulzWtdIz4fIWNlO6Nf/Gye1k+OCabU?=
 =?us-ascii?Q?aOwElvZ94YQpdn46BQWgADSvItMc5yjB8STo7DxxWZVxlyqBKDjzi65EUi3d?=
 =?us-ascii?Q?hyiALwS8p2pO8QWp539XCPIn4EifT6MqVLVRL8adowAsHwlj2RkyjGhG0J/8?=
 =?us-ascii?Q?04+CZB+yq5cCZiRklaybVaM1YptAxKRKInz1AceOCIXGZV+Niidrn5RSl6wq?=
 =?us-ascii?Q?A0/d7PSCE0EXdInSRLiECYL7sisKMmQnss1SjkVTQFvofEpkEkFFPFEaPjQY?=
X-MS-Exchange-AntiSpam-MessageData-1: 34Sz9HKjwVLQAaU6yy7BSWvnBZSWiq9CbbE=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 17b25958-328a-4a32-a52d-08df540fa769
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 03:10:32.0712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J6sB0l5tvDSdWFiUCWcDN/Q3VkMJnMkq3ykbehfhJhwHnVsFuFF6Huz9L9o9z5e6AIiCPKcEmfaidyEM3UTYjpGgzpRC9Y/tH5AW4ntw3T8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2030

If tipc_mcast_send_sync() fails to send a SYN message,
tipc_mcast_xmit() returns without freeing the SKBs in the
local queue.

This issue was found through code inspection.

Fix this by freeing the local queue before returning from
tipc_mcast_xmit().

Fixes: dca4a17d24ee ("tipc: fix potential hanging after b/rcast changing")
Co-developed-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v2: remove tipc_msg_reassemble() from the changelog and incorrect Fixes
    tag. Sorry Haoxiang Li for my mistake. But purging the localq after
    pkts is better.
v1: https://lore.kernel.org/netdev/20261204021148.91313-1-tung.quang.nguyen@est.tech/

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

