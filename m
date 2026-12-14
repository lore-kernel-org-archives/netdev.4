Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797213380;
	b=bU/4t1CL61c6GH39uyOLpEd0y2hGZkWp5d7+0+0XZiKlcotG2CXW/zzx1buzBODuZ6sh
	 28+DATTkziNkB1eIPzfHvQ82Q0lHlz9QeZyMTR1ABMM6r/xqxHwnr1w9w4BBRtN5BAgGS
	 iiqeRkWYJATv9PTHfIKWRXW9TU5SD070ss3gEpvK+NuCmSL1R5o7fWnoHdClAa/dX2k4Y
	 RP8yCsjUjDXVrySGlZgmka0qTrYEgFyjSYQ1kHnFTE0QvqwfA5d2zvz0OaZqB6LyPB2iR
	 SyMm+7BwcOMnxy+ETzrORsXkbYMrGeQr4yuf2+/UIVDtEc/cOtQXqJVh2a+wTmmUNYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213380;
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
	bh=bnE5D4W2rD3Zo1QbnYf7OwsH+YE4Y2F8cc7KH/ufFdE=;
	b=WmRCstqBwzWH3p+lDyAhPT9egIzlDFdCVvWvFB4/3r8un0TdOHb9XKmGjdmwztUZ6oM6
	 fZkC/FuqZuOGdA63eCcKg21tS0hGE6w14g8dR4DtAk6dpaE+esPi4BATZYB+KHav6FXA6
	 XGDmp62UF9gpdtBrmtTP0I2xHKWYktxt3lqFDYxDrn2lZgLOkgbtCnSEJU8NFzQ4Gpf6v
	 ZjmdULehBJHBBp++SYZ+/nWZRAfm9QyeiXhcjY84NCqoJRO7kVsGmz8UHCPnsYOEkPwev
	 wYP75BtzwgjCQGdWiMyseOEq1DhAxdRyU6rUxvADPL0YYWjQc4oyHDYIdn/oHBBCZ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=koWDPpUE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.17
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013017.outbound.protection.outlook.com [40.107.162.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A8B606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=koWDPpUE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pYmRdIfGjLSPyoFxeEfWLsUpETCtLfK7KsQaER1WghT1S3vDS16HyxlJkWFxtpTyZUB2Mlym0p6O2HzgjsObVDmK6vWegxj4tAfIvtAyIs1FfYToOlA9F19sUPqek2ioamWedLS1zzsW1ZIE+N+1WHpf1gSiaitWjr6lpvHyhMNh/N+WYNKcfhZ66ft4wq+GhVKAkAiT6QyPNSTu7waqpfFUS/PmvX3pA1V6/CIoqshgjc3nRqAZ1Sz9gmNUxd2/1Zo1OYLs8lZ0BV+xAcrbqffCkgKw6S014QKkCO6ExN8EKEhVN49psc1mYIOfkxiSZboLAjfdzLzvmA7M2Jqn7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bnE5D4W2rD3Zo1QbnYf7OwsH+YE4Y2F8cc7KH/ufFdE=;
 b=mSW01IS7Pt07fmcnD874SO7CUKkmdmkUfDOBhOrdPifnoaSa+zgBIEhPgs6OvwWe5XFGhoMudDSktVQobu5U9Hkb5BJzWGkZSv2sq2v482g1xW88bTjv65PmsjB55FKjJflHSxCbM7RMgQBhAfgSQfl3tKIkTYjaSeOaHCtAV/rnprdWrz0jv1X2OGK8uhydrMNVAY5tAT+rauY2B0UxH/I+vny4snstxMcp+f3aMd1QsMxjGj3CjF6P5poXu2i72Xs4jtiqjmPrey2izJMJHD91Mdn3F+d+lLNVf3g9iGxsJx0XTNwta+zggDXeYS3RTIo5VGgDjsv2VOjUT30sIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bnE5D4W2rD3Zo1QbnYf7OwsH+YE4Y2F8cc7KH/ufFdE=;
 b=koWDPpUE/1Ya4I9c2uXbd7tUACu3N7Vdigcs9hqgeR0TFMmGBw1PnIj8Xo2RDQlKvqLxvjtX8UUEwNk+pCjOj3poRKvY02mrmiQMejk1Hudv9zG5unUl9aleDcTmfRWAVAleTSkOvcn6DJUEVYNYWsoe1mi4DOowYDyUxwG83j32iyFJH/w8JKX3ivicOV4u8CP8RBcY5dq90y+TnBAJ/vN4/Zpb9lNtzhnEWcreTPxAfg+D/WZoPcI9tz2cvowp6voTux0nlEc9jGal3cD8Xw+deWqnHEBVtNIaAYZDYRNhJVTVPFBk4MCVTOZnZDOoL2rCcnAgD4j0XfLihpThbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VI2P189MB3609.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 01:56:15 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 01:56:15 +0000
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
	lkp@intel.com
Subject: [PATCH net] tipc: fix incorrect initialization of replicast node counter
Date: Mon, 14 Dec 2026 08:55:54 +0700
Message-ID: <20261214015608.87129-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0205.apcprd04.prod.outlook.com
 (2603:1096:4:187::6) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|VI2P189MB3609:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4b098c6d-ec88-472c-92f1-bc323f7a6783
request-id: f2ad5e78-f845-4e05-3f60-08df59856fbf
X-MS-Office365-Filtering-Correlation-Id: f2ad5e78-f845-4e05-3f60-08df59856fbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|7416014|23010399003|366016|1800799024|11063799006|56012099006|18002099003|6133799003|3023799007|10067099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7KBpCoDxRBGqbxeP7op53fkDd8ksKzrSfeGrvVQn8nBjH4/HmHC4rjtkra9K9egCDjKQ5FGepq8MU+0WGXOZQt53y+gOo9PErWcM96tBNnUNd2nbsKGjB5VYVKr8soZN+8fqyK0O1kgrqQjwoqa32DdsC+RUNgzKzEhk1PutacOWGWGb1q6TUO6UlI+LX2sIyUTeGutdsm9+9M9u6U/dzSr56Uk3yPiwpH883PkZwS8G+ZCBo5/+8aBEiSgHMSG5dN1dE03vuSiCtDwgmr8PeRoTyf5cq+EHyXHH9hqnFUV/5CmOmk2EQOc9873UoBtBccsRv7uOqtG/I43cpQoAMwHGL4Fuy83ijXvCGpfaIQwKXwnuHLsSErdGcSnC1YbtizOwlniLhMjdSOr5fr1OT8u7cFMLChP6Y7wZZtxi9uGd5cy9eN1nSSMLe7AVHOdn+ZhutRsvEi8reR9u/QprD+92gKAGMyb88ZZZDmnsMB8aanZz44bbPoehXBK/Mt8nUcXZps6STPY5erMeOcTdsq4qsMbdIBeKfL8/cHAKa4GROb6JvJTZVYq84T+n47eyoX5GMWmwe813snSr49e7AZ7rHGctSQgSZPirlf6z9YKozuhRVl7ccgn7Zm11w8GHERtGiQ/mR28FjAchGfudvJ2GH5TlBucToa7+uQ5LMzk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(18002099003)(6133799003)(3023799007)(10067099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mJQBNni/KKqqntEcAviC+uB35of0BUcGhNcutk+rywqq2NBPX3ARJrv96qHx?=
 =?us-ascii?Q?CVrq6udL60fqsMNORSTZvnp8djqW8olI+SVsHw+enaTMF8ZyabrOwBereFPc?=
 =?us-ascii?Q?TiucVzZRy5jxFTWhVAskNq/akIVZFTTzreBQgiteQg1CUNqV3wJRjBuwEpbp?=
 =?us-ascii?Q?Kgl1ZrDp8ThNzgztiegLP3Wt48UctfnsCtRVYSbIPPaeqTPH4aFp2u3ZnAjw?=
 =?us-ascii?Q?Z/8U2o5S4v4bFOidBz61psx84Z731lhvdPeqG0zJO8tXABzEYqy2gdwDM2Zu?=
 =?us-ascii?Q?HgreeNeJvM7zN4oofBRM+C7L7uDcv5gQ/UuU2oivUcLychKNz+V6mHKWlIQp?=
 =?us-ascii?Q?pDFzJ/x89NtHSlIrWVmdbkeACZF6r5qb4LYdrGITLuQg94mEujLGHxeB5NGD?=
 =?us-ascii?Q?//R0o9Jb5pAQylaM9lHgqTnf4bDudxTn6aigpcyLBr6zwyp4wZM8QuZ6rYHh?=
 =?us-ascii?Q?uDJ5BTFinseHmjDIjv246wF5Hl+yy0FnqZkb52kE01XMMbMqQrKOy4EGIDlA?=
 =?us-ascii?Q?Me4Qyas1kqBcjo7I4qN949HR7gFnZYqayZeA5fgBfqU567mUXG8HiamKVOt7?=
 =?us-ascii?Q?/znWQALZD3pVhW6M8SlHCHc0JhQjOoaMWKtOyReTv9dGdDe8Ee61wDsLCK/m?=
 =?us-ascii?Q?bmIxsK9M+aT03a2jlMBECfKfmkpBY1XWqmnzvG6dWKZDAQ8E7GSddmTsH693?=
 =?us-ascii?Q?UwGdU9NxXdlYZtoFIf3zZFH9Ko3Jcn75S6W8WGEQ7z5FScNqoMquab0pBHY8?=
 =?us-ascii?Q?1cFXZTnTap+umduYR3gnHZ3XCj8S6EtfUr4FLN5McNc86UIJM0KSpDDxmBrq?=
 =?us-ascii?Q?XdS+BrrkpPEKbbv6L/9f87TZZFxbbQ9yu+Gi8O41cZkNIzSzXtP/3yK5mb0N?=
 =?us-ascii?Q?LGLIcKmEd18MA23Fy8nCcdlpUoygAeDWnNgXb2BfEALVhV2qpekwUFGaO1zf?=
 =?us-ascii?Q?N5fbI63j51nGUtz7EkMwrzUeQc8kv4CiKLKM7dfj9liso4I3M/fm7E7FU5XA?=
 =?us-ascii?Q?1h/JEsYHZqHo/D1nqwu9MO4/oDVxcK9rY24oDh6YY2Tb3ZMI/jq2ByTtqswU?=
 =?us-ascii?Q?eaZmDSRu016lb/2rgNg7ep4KKk8oExnnBwDTR5/nqmPp057FQUk5upjigcWq?=
 =?us-ascii?Q?Meo6CcsaHqsLBD+Ye9YXW0mD8mEiNhMYSNkzVTpbImHaxgledLJ9HTGL0L9E?=
 =?us-ascii?Q?7Ossow3V0Je/zUat/0VmlqBFGsPzAkRGp1bn2uJZjaHuQSRui1R723gl/tsj?=
 =?us-ascii?Q?Ky52+n+mQhU1GiBXIe+oILBMzUHjL2s4sUngcueuB2iu8vV9MP+H+aXYIUfx?=
 =?us-ascii?Q?3+4VV/hS3k8J8QCN599sDu3YB3ztLFZ2C2/d3X9IvS3TzLCTZKPpKCBkbBx/?=
 =?us-ascii?Q?RojVYbUHuOSddFNt6qbQ1/Odmr+MENkAqcTlAvQbGVGSxPZKUNRB2lSTIiG1?=
 =?us-ascii?Q?/WYcadZ6MeYoLBXeM5Wn0fmTCm/5ILXKgVK4Bdd9mNmZ7elTIwSMslcme9Ob?=
 =?us-ascii?Q?DXErX83lSeeLyw0+cgn47lyBLyVWNqImUPrwucRjkCy3agLoeIr45neEDdzW?=
 =?us-ascii?Q?Nl1fJXqdklheLO87ypAl8Nz1fA/oTj463gkq5xa4CZ03mVPq1gqnH5qBHNjz?=
 =?us-ascii?Q?MRRzP4/sI9y4+VZ3QZkMao1DJFGMkr4FZf5+TTrKx8+gsS1UZZ9KH/xMuvmr?=
 =?us-ascii?Q?siIT537fQG6kuNvsAVGo+ncpexIZEFVEGoFgiMNaF+uBgPDcx7GxhQluClth?=
 =?us-ascii?Q?h/bb7YtvEONfYCT5dPmiYLyp5PTocLhVQAEltMjsGMU/HM5YiH5hiNhfc4Vi?=
X-MS-Exchange-AntiSpam-MessageData-1: FlAfPwbZCr71UlgbGvtsxplAYPxrmVS3x/8=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f2ad5e78-f845-4e05-3f60-08df59856fbf
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:56:15.1895
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JYO+HYoVhcFSP4H3j7OEV5Gy1fBzWTp0hzBfiNZwTHdWTK3ufD2XTLX2Uz/WJ8xBghyTDkDd1vvqNvB3v9NCHHFsJK6B0j8zqfzGuKDAeaw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2P189MB3609

The TIPC name table uses rc_dests to track the number of nodes
available for replicast transmission. This counter is used to decide
whether to use broadcast or replicast links when sending bulk messages.

However, code inspection revealed a race between tipc_net_finalize(),
which initializes rc_dests, and tipc_named_node_up(), which
increments it, as illustrated below:

Thread 1 (tipc_net_finalize) | Thread 2 (tipc_named_node_up)
                             | ...
                             | nt->rc_dests++;
...                          |
 tipc_named_reinit()         |
   nt->rc_dests = 0;         |

If tipc_named_reinit() (Thread 1) executes after nt->rc_dests++
(Thread 2), the counter will be reset to zero. As a result, two
unexpected behaviors can occur:

1. User publications are sent via the broadcast link instead of the
   replicast link:

   tipc_sk_publish()
    tipc_nametbl_publish()
     tipc_node_broadcast()
      if (!rc_dests && tipc_bcast_get_mode(net) != BCLINK_MODE_RCAST)
       tipc_bcast_xmit()

2. nt->rc_dests can underflow to -1 when the node goes down. As a
   result, publications are sent via the replicast link even though no
   replicast nodes are available:

   tipc_publ_notify()
    nt->rc_dests--;

Fix this issue by removing initialization of nt->rc_dests in
tipc_named_reinit().

Fixes: cad2929dc432 ("tipc: update a binding service via broadcast")
Cc: lkp@intel.com
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/name_distr.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
index ba4f4906e13b..1dfe8475a75d 100644
--- a/net/tipc/name_distr.c
+++ b/net/tipc/name_distr.c
@@ -415,6 +415,5 @@ void tipc_named_reinit(struct net *net)
 		p->sk.node = self;
 	list_for_each_entry_rcu(p, &nt->cluster_scope, binding_node)
 		p->sk.node = self;
-	nt->rc_dests = 0;
 	spin_unlock_bh(&tn->nametbl_lock);
 }
-- 
2.53.0

