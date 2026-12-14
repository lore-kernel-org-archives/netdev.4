Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797213136;
	b=1dT9ffbYaEJFQOfmCsd5GrPm0kiIlkpLg/mn451SHbQs57ogM1CxTBH52P9+hYpZLT0Y
	 DxBA8mNm1GGTU1C5wy3VxTGmSgLSQ0T+Yr4spRLwbrxLeJEQLbtYlUp+ajb6w0YBvPt9B
	 kKbrIaohIfFBZsBy4Fn1lSEsj2qxP3HjauPEYCGDHzlDqhuirmB3XSUSswgclIQ6k2GMc
	 wmpTWQ+2QcNrK8jb+yO2dmpNnH6aWwS3jYRiv09fBLSzscAGW3nokyLV8j5tEKxAf/Dqu
	 wIBuyQIT5NgVKOT1cBoaEVFkFz2/Ew+jdqlARrzuzyLgrRaqE8HKAj3XfGlwhjdn7Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213136;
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
	bh=89RLjfcNgJXHkKyQ8aL5ek6XlXWmD/0WJAEcY8XL2bg=;
	b=4ZdMMpXovx1tvsFj84ff5PHhrMrC5CL2bwWjec3G7+ae8NuIXkxdyPdpcNKuUWExv3np
	 BWteTNts0O6T066l5mYdksfS+1at2VtgmME3BWeiSjxxpfRf9k1v4vWIaAFK+HEC1No0p
	 qGFur9Mqcirw7RE1LN9vdGhipkiiTEUHML0xcUCYBHeDuWR1PvOWTmYTLiaCcW8ipENHE
	 ULOrp7j1hQi8PvDW/45xIlFeIOcJzrneMaBegmwkm0TmD8g4zcag8t/FMUbDaviU7oQGQ
	 /raiKznImVANA9W+bMoySnUpieP4RowCkefK70Kisq+bAD6FlGKxQpe1eRVb0C/W1eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=k8U39czt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.63
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012063.outbound.protection.outlook.com [52.101.66.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F0C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=k8U39czt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K3vgnrRYsriOLLBpnmUvMpNiTeP0TpI8VqTf5aHOd5Ul0AbZSRfINIFcJgb+F8Zubkrtko8b/B75qiMg53jMXGOr1qlNzzlHNrez+oqTR7Q/B8Zo+kTIdSIoRYiim/bNlMkIO67utEPqL8XDhkCpNMVqFbF/p6OJObhFEphApghvq/jDU6GHOwh5+5wIytiGjJcze493ZQAaGBD5dQ4UKvYqKzKO5huCGVUZpx+VC9FrtEqW8KGo5Y5wkjwAnzSPJbOMF9bZU0pni7oFkKwrQ4lU50hjJTZ3aN76fm9fC+TLkWiQbziX961f2aveiWiedaNWgkRQWgzUcxZvxkkg4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=89RLjfcNgJXHkKyQ8aL5ek6XlXWmD/0WJAEcY8XL2bg=;
 b=gW5ihP2NuZlmXc6dmmG4vLr72DAHuu8GaCvE/yDM4psvWoOtChGIZLwxVYd/ICupNfZP0JcAiz4o7nCBdFZ4OFyUQuC404e0ICXwxVrchUMlh8AgW+Mh33wxakHLbKfkZG09iMFBjPd8OP+BfyvexCMfLwWM1+6DU4QMaaDOmb5jH+znpuh+SAUehQLQW4K/uNjFDwl5YmX1ICQpgP6ppl1DhB8Pfst6HpmwtU7U+EVQHM1H4/hansg1o3G/R0xOFJW2vrnRKuA0VHc78/uCGlv7ZJSwHtqYihzoROS94ihJoIL+SKajf6KmqYWPzNRsvxoQrxJkksg2d/d8OfkyHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=89RLjfcNgJXHkKyQ8aL5ek6XlXWmD/0WJAEcY8XL2bg=;
 b=k8U39cztd30sNnYiA4VGxmSZ+Z+G2ms41ghyMj85826+alZLcMcjT60vFzPBGeztMYuC3DXNNadb1b3OeKLVr+aP11RcJL05g61wKNJoUQpVazRT8MpLzSDU0BZFTEp4pUjyq/8MW0hbqrdPfvKg9kaK6fdUVO+9sMgFjduppRVrbn820ftB9eLR2I0ILNVpt0o39cOrhrqd5yZVL5HRVnUPp2qEPRPqpbsZH5THM/ivLk0XXvDmu1nhHKlmA59oQW96XN2v9nEX/sTd8BtXrQ2ExVVUQ0FGghiTV2Tml0DQjR8iB4L2uDddTWOtnAnHMKw+xDvpVv+Ii8BVRjLbNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 AM7P189MB0824.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 01:52:12 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 01:52:12 +0000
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
	Tung Nguyen <tung.quang.nguyen@est.tech>
Subject: [PATCH net] tipc: fix memory leak in tipc_node_xmit()
Date: Mon, 14 Dec 2026 08:51:57 +0700
Message-ID: <20261214015205.77985-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0142.apcprd02.prod.outlook.com
 (2603:1096:4:c9::11) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:10:472::8)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|AM7P189MB0824:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2862bcc5-4d9c-4ba0-bca9-18d856cbe668
request-id: 292b0452-f38a-47a0-b936-08df5984dee6
X-MS-Office365-Filtering-Correlation-Id: 292b0452-f38a-47a0-b936-08df5984dee6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|10070799003|1800799024|376014|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jE88KbhcVmoMEjfhg+Qkb7axhzScTUxpnVIVDhRNo+dypyylv4ZD1pG1FQDUfQWCVzBcwZ0sJJKmfMwF3NxegywaOtrNUiwuetbLg/b3Dunfb/uTUSJKAInCydemfMyBo5RntDQBoCt0jIYlR0wMs8I7fcUbBNmNNlGdT2eDzEnXBg+XBX0VkvQBr+LP2zj88JKcZO1lVMmt98Jy3p+AYRgniFxb+r6H7sdolCzKhhKpF4KDEe2JlA18BmnhF2lO209jUlz3G9d5v4Txj3pSp1etMaPihR7fuPdmqB5lvUy22PaK5jMmNHkbfnTp+pL+MRszVWnqJy8KBpcdyiQzneD2vswOFe42NNDoc8lDZ5aie/ydT+ljHms2cJajLD1oVn2n6InWhqPj9V445lkLU+5i9MpbagncIXnYR+2837hGIcDfbL56UmPY75PmKJKV6NAk5YsfLsjmQmjOefLTuALEy/E4cyEzjO4yVnMLe7tj2A1L3iftCOg90z+n4M9nyNyYxeRpubDWj+w7XgJ9nmwg7zQozHwIwrNUkp7CFj/Ss4CC0F47g7gExW56DG2PbZYptnml41sxM//ksjc4Azs5bzc9qLr+e+Vyej4nIiq1eUeTIhz6T6fP1LR53N56tp7RkpF4odD4yPDZRQyY5W7p6RuBSxptetF4Cndlsr0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ODc/tKappLVsJ2AssruXn8m1O8v6pApVTknB0YP2kCMHrSGmpL1DOs9LKMKK?=
 =?us-ascii?Q?CPvLOfb99YQVOYNJD5VG8b1A39oZL/LNN3KRqe9C/Wgfm1S6RqXJk8Ndoq7H?=
 =?us-ascii?Q?QCj0PUieJhOqcKvzSzE8AJZaf3eumE7UZieNDkuhmRwM/KnzRhvigTAGLc5k?=
 =?us-ascii?Q?wMoXEo9b5R9H6Znmi0sQOJ+7RMIlQyuMGFp52s7KdQmoJsDbc9aqhGBLXTE7?=
 =?us-ascii?Q?oLANF6+wHLyXjsYxbOH/ej2SlAph8yF0cE0IExzhk+so2qvWsKC0YT9rW75D?=
 =?us-ascii?Q?Ojhf18VpcF3lSI+KJTlP48BzJxSBXvIOMvw/uDAHrBg7vUEkaT28jjSBR1/5?=
 =?us-ascii?Q?LwB1CAMll3nT9c7Z3mN33oORJ5l+NzfqXkupCi/cM4SyCJrre1VunxllaVSB?=
 =?us-ascii?Q?Ze+VRz9Z2uhG2LdLQsGYHHforcHm7/YRkKqcfDwUZwh5e7hIiU4iubNilJnu?=
 =?us-ascii?Q?QqFV16Lsxd+jbRcDpJ2cz6IZUa47+QBlsNlAc9esJg8WKjIP8PIgr9sk5S1v?=
 =?us-ascii?Q?hbprLx9WWSFi52H8H1FPlbUQUoQfPGa4BpB5hjzxpnKlq4IpCL8YG/kAPTq5?=
 =?us-ascii?Q?KE1vAvV6nuNbzzA4R8KXXewfFzS2GbpThHPoBcGniI38u8cxnnN8iCmghTt3?=
 =?us-ascii?Q?0QH7Eaonf8xUpQa3LTwB7FjtjoxhL+aBaAN3kNQpxqVuW6YP1Ds2chdLvTy3?=
 =?us-ascii?Q?4fLCVEoBEqx9CaRn2gcoBIfrsuKJIzrekqoQRxCi28clCu7q704rnfnTmmKp?=
 =?us-ascii?Q?igUyjU9TKNMDP5VCwF7YoZfuvhkUH+Zuqr6WgJbQDkcz4APEPRmNp+7BSmJH?=
 =?us-ascii?Q?7YJEHFCuLW9ZNsQYb+cqMhNO048jQVC4tBs7fnd3io0PX5Pn2vOzKJxPvfvQ?=
 =?us-ascii?Q?b5BUElr0ubwztysUKpyp29Br8mJeg+FTLNAIaL7vb4UvUcT8aYebvlZQ3RDb?=
 =?us-ascii?Q?8yLtT+UedMQcNZvOS5mxofkQhXQl3VKyjbJ9GvMuFxGtZJJC0NuHsijsP/TY?=
 =?us-ascii?Q?wizE7x4l/eMbEXAo+DamJcz74B6bhulmM7vhm5MStHwQ1mqBhhbqxumG1d7q?=
 =?us-ascii?Q?yq+Y4MianUKY0y/ymnNqUOLgJfgOmRDhrEj2vdmutjbwA0hYtuJayMTpCT2R?=
 =?us-ascii?Q?kOsaXQvcLjf9QIeghm3QPzSl3LFRAHntVJS9/zajmeHw4or0J5qNNMm7rV1t?=
 =?us-ascii?Q?w0HnHX1uQz46+Yhpj5xqc8gBijW/IPfHb0F6vk7SeFjROjvBh5DWZIZ5bFv9?=
 =?us-ascii?Q?8V4O2/p7qSm5xrL4nn1woedds7qDmGWPSTNw1FEHH7haRC3vdibxcY/zCPCr?=
 =?us-ascii?Q?tQHYB9jVIn+TH39GhiMZFW+VwTxsTGRWIIwyhe5jmKRNGjaaiUrN/QGypub4?=
 =?us-ascii?Q?vYmjqaPOSZM90bvInA78zF/OLNhFtwvNYhQDYBQ8NHKxZa6FbD1rxe6mwjGG?=
 =?us-ascii?Q?Ekdio4OslyZAQuR2V3ZxVsHP8dPKFpfXbXKW2LYydP1B6/LejMrHsW5nzpEp?=
 =?us-ascii?Q?aQZj0sLKGUoa1TCDyOf03N0dAJp9mGNZN2c5TpxbpvH6HHOLYMvxQ3ac0q40?=
 =?us-ascii?Q?96T2TMOQLFrv+DS4OTcRlG8jR4IPj8eMPKQTQ3X069uXwD5fmOq1htWZsn7T?=
 =?us-ascii?Q?CxiwAlyHRb9fKoeePILOxIJRDZX5hb7zYYL4FaqVsQtRXlFKwnanaR1a13x8?=
 =?us-ascii?Q?gHZ/7rVWyUApnG5MQCaq0lWRlJWmABjFImO3IUm5EwuenfWbhK/lmlRBq5VD?=
 =?us-ascii?Q?69P3dm4+CjZucnvpARLJ9rl6pM6bw7DG/JlQWigg4lPf7IZ5A4aA+84yFdd+?=
X-MS-Exchange-AntiSpam-MessageData-1: AqNXSVGXGRCpRJyYIxpSRxcPFz1yt6G1JK4=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 292b0452-f38a-47a0-b936-08df5984dee6
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:52:12.1450
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zAEHZgWMiDKQj5+n5eLgTGvInctrCSHHnbXwC9F2WQc6zvC1wBSAgtaiMdg59C5GmdN4dZQCWFebzf/d9jGBUmsuHBXwqJqdezshZCWYTqk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0824

The following memory leak can occur, as identified during code inspection:

tipc_node_xmit()
 tipc_link_xmit(le->link, list, &xmitq)
  ...
  __skb_queue_purge(list);
  return -ENOBUFS;

tipc_link_xmit() purges list but does not purge xmitq. tipc_node_xmit() does not
purge xmitq either, resulting in a memory leak.

Fix this issue by purging xmitq in tipc_node_xmit() when tipc_link_xmit()
returns -ENOBUFS.

Fixes: 4952cd3e7b47 ("tipc: refactor node xmit and fix memory leaks")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/node.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index 53b0993c2c23..d84b0274fefc 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -1747,10 +1747,13 @@ int tipc_node_xmit(struct net *net, struct sk_buff_head *list,
 	spin_unlock_bh(&le->lock);
 	tipc_node_read_unlock(n);
 
-	if (unlikely(rc == -ENOBUFS))
+	if (unlikely(rc == -ENOBUFS)) {
+		if (!skb_queue_empty(&xmitq))
+			__skb_queue_purge(&xmitq);
 		tipc_node_link_down(n, bearer_id, false);
-	else
+	} else {
 		tipc_bearer_xmit(net, bearer_id, &xmitq, &le->maddr, n);
+	}
 
 	tipc_node_put(n);
 
-- 
2.53.0

