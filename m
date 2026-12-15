Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797319427;
	b=Vs73w/UT4WV1RdULAR7gFAh667Ay4Fxt4jkmTOHuqZnuwKdCZUWVJWvTRYeL3u0TImTf
	 +owllhF/DFjyBAIXrRIbJC3wddY1CWD3Z5NXmwWiu5uC0BgJxrCVhNmFHIEhsj8U5Kvqw
	 LMYjySCAdCnhsOUlq7C3VuzsJeQMqwz+Rfkii1C19+gN8VtZooNjiJk2L83SJX8HIZzYZ
	 KY89xP0aQFqIE+QnkKvi20+fzxXD3G0anIAJ/TSQkRP+Mm1E/SRnsyzmDGR9hNFluEkaN
	 QxxpkU/i8wG4686TaVtTVcTQHCCbMRYhVqN1T6osHtV3wPKnz8Nsj7wlNc65iI00ysA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319427;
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
	bh=2iWuRP0NFH8Jdbq7epiCATgQCG5f9gitOhSiZHAaxD8=;
	b=AcPdewF8Q3UO+sY6fcCoTR9Rorz4foJ06jXUX3XUox9Nc7ENYrEeuRZeN7mN1DomQEMh
	 N7E1vCSlGPNtdGBvOtBvO+8h4KZxwB55YskA3AvrkBNRE8vhhkSvCLpTlDyzANWLzSN6e
	 j7Gw0gpiteYWKjDhaw8/GLAWWGzyp7atvG2AU+fFrRIfEf1UuzMyiqQF6kmfmjM7Bk0Tu
	 /Qa2UQWRM+7A3PiAQnbrWhhqr3bUau2CKE+g3zA5728QzJ/zhf73zmg3rvMygJSPUXgBm
	 QtydlqpleV8jFqMykmtOpfMlIbUwXIT1xNZucBs/icPxZuRsIJ/NPLzjSPi8+ttPt9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=SKdyPpcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.18
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013018.outbound.protection.outlook.com [52.101.83.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D368606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D368606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=SKdyPpcL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JQlTdZ8S2nRFloL5zJfXSJWmhHpWTVgndKdwXifEJlrQJM5ZWeaF1lIpMl2nsdXMhm5X/yAa8ZNLORTmvHcFdNDntwsvRUUb5dWWAnt02Na8kJi2AvRuyYLnAe13PI3v444JJqIxYmAXOSGGl/IeI9kPAJRay2LSB4k6D89fDokJB7d6CqstW2jHzVCIOLmHOEDKC3MSyMwrmgQc2pcSBrF47tPorCL7an1A5yLhty67q9J34RS3xM7Ojb1di/QoAMaS3EVfwT9Rs7Nc3hWxO12DCYe4zAFBHhaknu6CeDaXfvgyY//dDbZwTBqQm4cOC/anrfOLeAL/QDFwGzjaig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2iWuRP0NFH8Jdbq7epiCATgQCG5f9gitOhSiZHAaxD8=;
 b=tsUeEGpmdt9L25aVVgR0mMbC1E7EQDWFV7Qw8waaidtBSu6DR03r2nHUmGcN2AYAouV+W/vrGidj2fZUuoRvl6jplR7E2eXpoSWHzQROvpU/S4dWWxK+/fFBWlIYoQfJ7Yg9XslHgR8Z8AqnpS/jW5D8vR1uthkrhKIo42P6iOpLslUHKsA3wUVJLNzlZs9gf5FiQ5S0AjHaKgU5HQ8eHqT6k+1QSjKCsNJqZ/NZIg6yU8HkLYUH+zhUb3S30ZMzW5y3s3n4gwLeRXoyzGBd2nGBr9JK18Ocw9xAYB0CGZ0kTKsaJ13PpMXEZ42C/dAtnSIgojcQXfiQGERaCncv2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2iWuRP0NFH8Jdbq7epiCATgQCG5f9gitOhSiZHAaxD8=;
 b=SKdyPpcLOqiJxndHMicgWZeGB+PiCqhgrHacEyYxOa/jr+11j8p7PBVjK3K9oR2Tn41GKyv10pdDDfIsA7pyDPuyivRO3xxeXwcgVULlwyGl1olv6agYqZL54HeTLlGwZkjq1lP5c/uV+Zp1MA0DUSL27BOm44CeV6m3B02ylj9dATTfwpiBhZdG3sYBQUxlSi1NELhsEK0SsiTG8xjtZIbhssa+3CMUGbfFNRJ4Xn9E4ps+6MeMWgwfeVwwUOlaRO1AIojSr4EOQ1xfg74sTnlKCEgQ4QkN15bihUjKAnvj/L8tKZiQkcvLOKTFj8r63ZzhkA2lTDS6ssL67qi2MA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 GVXP189MB3427.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 07:23:41 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 07:23:41 +0000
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
Subject: [PATCH net v2] tipc: fix memory leak in tipc_node_xmit()
Date: Tue, 15 Dec 2026 14:23:08 +0700
Message-ID: <20261215072335.137323-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::8) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|GVXP189MB3427:EE_
X-MS-PublicTrafficType: Email
client-request-id: ab71fcde-cbfc-49b5-b0fe-473a4a354f76
request-id: 09a79ff4-7dc7-4151-e9cb-08df5a7c57ff
X-MS-Office365-Filtering-Correlation-Id: 09a79ff4-7dc7-4151-e9cb-08df5a7c57ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|18002099003|261022075727099003|261021123027099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	iuOgvIHA3+QcIKTT4hbyo5EEhB27tVoiJVFB1CFWyQ8D0f/wgazOy2o/qkhOqlZED0QKcDMHmDcnkI+00QJKLfbLoY8po4uYpB152wVKLEciDZ8BvO3L6a1AqVkk7ObCDS0gm3TM6ZyJudTcJwWpVfNJWvABW4fK0I1dqDsTPEpuDDT/Z+Mtp/eXs/9vbrAKpyVczgEDRfCOXYvbOanzoTcr5Q0rpdbJEXiUKWE+DquhStX/qASL+12wGiKuqmB4uLb15/NX4wTAbMb20zglOHMWuucw5eSQ5DiJkqGQ8epJMy5i48YKgzJk+/zCuDaDe/iyCKboCtY0xcHRbia5TgbulRxxdg4dZmNFAV/+dMJmYAc5pAz2mwg8la4S/eKeGmqxw4Nfa3lFdEFCyGBtThJG0ea3+fTIiSDC0CpgP8VeD7aguGFPKZ7iJW9Hn39BwG+jCYEWGeUe9Cusvml+MFbGNxxq9UGLN3AhkbHIpWAH62Kn24NGrgGjNjaoD2GSn+DBPXd5RGZfAxaO3HKpb1QY7RwruQytafhMKyCYEsC9QlEaeWqb8IjNi3q2Ze4NA5UKylGqghN9h/K0tivLk7C8SYhyBnPAlmGRvGWWCm+ZFjVzVlfVu4uqH0tqrXor
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(18002099003)(261022075727099003)(261021123027099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cJ4o+wwsk0C8oKVW9bPrkC0sH47BnOQ68aoE4EmSCsQICA/xzTmwPbkZN/ST?=
 =?us-ascii?Q?oH+G+h7mu+M3ivpqgJ9jkLZy2WWXuKwI22BYSK9KgzukZGs7oDYpnEhlz+pn?=
 =?us-ascii?Q?mmxcZgpZwCB3s1kPrdIcaBUmPOdVXLKCIcb6lH1uVZ88I1Qsv7DKOOopEary?=
 =?us-ascii?Q?igaBM3NzApo8smMdVrw5NRPq/D1ICrY5JsOqv5p4tFf2u6diyzRS20pD1fwF?=
 =?us-ascii?Q?P4KHnCe0p3jNZ9Ico2ReeVbBd7JWVRr5JgiDby1/NgpoCTdRW+ntecU2h0bz?=
 =?us-ascii?Q?n7J/eqLWWDHCoy+Za2AwvOvFDQJcfTb0HVKoaMMwGHhd3INpgkSBBpJqmv4p?=
 =?us-ascii?Q?EqRYcJUfo/6MW/D1OqaaE+TrRFD9WTnTJITKXjmXMd0oya916DTZBaGodjji?=
 =?us-ascii?Q?GnSXwwx5xY6QRoyr9baxmbYFnbBcPK/YGtYLPe7Pg8zLvguRgD/DYgwbxAm/?=
 =?us-ascii?Q?+Xf1eI5ZpvDQizq3OdNqHjNPlvf2oD8m3EU0XavDkDwNSIYQvyJvYi0Mjl12?=
 =?us-ascii?Q?FxaIefGKjdXCK5MOTxcU93oUC2UwnfU3AhUQasLwvy196MSKWKW6amxqwt6O?=
 =?us-ascii?Q?hrHC1KXy4SS8iBxYb7MBw3docXn9fI0DOR1TrIDnZ1FZric0HB5pACkwfbyL?=
 =?us-ascii?Q?7vigFKCM1Ite/40E1KJ9urAv9GJDO5ZIgeBuy8KPr1GCYuJuALxB8u0irdJd?=
 =?us-ascii?Q?RstJC7AiQD2TBSt/g0uOg/oA+Xnm2fuhPc8Zv+AjoYXzvPeIK4bMz0KyVF2/?=
 =?us-ascii?Q?2k+bNVomMy4lTlemeWJrJui2cGxaIuUAlbldupUv5nqFzoF0LGkRXJDnw0tb?=
 =?us-ascii?Q?MSMUYA48FTdiiN/SaFc/nlsdQuZQDCmz5jfXB4XNNMln5JpAzQYjvw+2qIvs?=
 =?us-ascii?Q?fxeVRoWC+/gatFNRcGqKrEgZtCdxHZmQ7F1pPDZpqoHHzSKjsiv1P0T0w1qz?=
 =?us-ascii?Q?Uxxk+dmGhv8bEMXQcwGxUrg07mm7ZRiDXTMJnTBGcBPEKjJ2Zf0pxEZLAmVL?=
 =?us-ascii?Q?jm9Jsv6h2OWRpENBEEg7VYCTRi95VwXR60y//jxxwWSN3TzNbtEG7G4Isev+?=
 =?us-ascii?Q?Oes/NwtsHhFifOEeoB84+uCP9a4q7ob1MR6ydk7deksXd+/sh2bfAOswo3jb?=
 =?us-ascii?Q?DarOKn/obD14kLpr076s6rv3tn0ZNE8Yt4zMa1XuL3gLIOwJTO7uvcUm4l3+?=
 =?us-ascii?Q?FAygU9RcuwzSArLUg3AqAcv/DAP1j5X5TAhq6Uwmg4Madtv/colGAx3cqWTc?=
 =?us-ascii?Q?+UqZdYM0EvljnwufVe3DN00TuRlXFnVRHJfAzbNFjVoyWd4YZ9a7nIhKwGd5?=
 =?us-ascii?Q?vCE8rvSB7Gyqz/R1tyAp616Kc4dRWhJnSAvtAVi7C8YNyzuwTc/CGd5h8NY3?=
 =?us-ascii?Q?vw127eCcEdrtJr6Afzdb5AjZP4V6y6c2NqN4h7odvV+r95VUG5+el/jImZ0v?=
 =?us-ascii?Q?+liPJK2Bc24XOkd5NxrOFo5WRhsDkUt6EimKeraI2ynpyaNZQ+kcSSgYATm8?=
 =?us-ascii?Q?PkiuyiEhCE4N1W8plOszIpbS3xbsoRlr/Rl2WJy69Afwneb0EKjhDMMLkrgb?=
 =?us-ascii?Q?b+rkkTPP+bJUpXZv2616UOHbE09Z6kXb1MD3CM5dwi3HulbxxGbgeCT6jy4l?=
 =?us-ascii?Q?O6SUNC4wkyIvMN4bFvPlB0znd5cpxH6C2NOrzSlr8xaf7sWyjMqsBe9FFWvg?=
 =?us-ascii?Q?d0H35u1y3pCoRuRJ1YR9Obd/dT4GV3kYqTfO3rzoBisqj3gFZ75aevsqwvID?=
 =?us-ascii?Q?+h691sSbnFz2zcSk3Q5n9np2XsE0rGmv0h/CG1hXcIkbXUqWsu9M5vbIm3hj?=
X-MS-Exchange-AntiSpam-MessageData-1: L8+ksDAer1PLtMz6QbsLEw7d9NIvCOB7+rI=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 09a79ff4-7dc7-4151-e9cb-08df5a7c57ff
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:23:41.1124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oRcOM4GGRsANawt7V1eVZnHrsbNl8JNH70zP/XiTyNlLQANxeqdYp7BA/dFg2zaF/Mnn7oT88H+6oSxkp4CjA5WFEtkHfY5x/DQLWnFNGg8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB3427

The following memory leak can occur, as identified during code inspection:

tipc_node_xmit()
 tipc_link_xmit(le->link, list, &xmitq)
  ...
  _skb = skb_clone(skb, GFP_ATOMIC);
  if (!_skb) {
   ...
   __skb_queue_purge(list);
   return -ENOBUFS;
  }

tipc_link_xmit() purges list but does not purge xmitq. tipc_node_xmit() does not
purge xmitq either, resulting in a memory leak.

Fix this issue by purging xmitq in tipc_node_xmit() when tipc_link_xmit()
returns -ENOBUFS.

Fixes: af9b028e270f ("tipc: make media xmit call outside node spinlock context")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v2:
- correct the code path that actually returns -ENOBUFS in the changelog.
- correct the Fixes tag. 
v1: https://lore.kernel.org/netdev/20261214015205.77985-1-tung.quang.nguyen@est.tech/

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

