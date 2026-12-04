Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344381;
	b=zqtUGo9v1V1LVxtZ/sDTuNvMl+aA5Y7plEi2Aij/nI1fveeZ4pda6WWD7XgFngtno9zv
	 MZ3Ce8AygA97cJgbi44Tej4I7nvhbrKVf3DucELXD5ZXc0QX4BT8s/OUOsJbLkg4fNK6W
	 tzbbW0LQt0tmgFmJCqZudCk+BbP8gFjyfAlMvGI46SBCFWDkSy+sXr8JBP1fHW9J2mtGl
	 wvusZCKgSdecmNd1M5/ZosQfbqHTlOBGoecDBQY9NrTfhe9hieHMqaRT2ADAgA5k6TcCx
	 oNWEXu7slGIjnYW9JdwgZfknS2dKMqfOnHbdxz1yJgsUGAUlwNJuKHZKGXQD+mfmrZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344381;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=cspQA3il6t9So1iUwcq/VbA5gMJwDppYfxlDv0MQYCE=;
	b=wfdsrExUmsGjO+7JvOBwS7w9h0yBmJwPYdd9icofXzkQB6/S84F2RAAUJUD3YCJfmVQc
	 iy6VKYFQqhKpOiIIy5/1Oyb9o58uICHSngLQ4AiwPyJj90opmaGXRTuQ1OqOwJe4CuDLc
	 YeS+bItWiLk7EjI4fWTKhBQ7t6WhdLiTRQeX4Ab8BnrbtPX1drFA6LEWVH+GIO/M+R+Oa
	 owJ/f7c/HXkXXMs0MT8t9x5k1n6wRFFxOAOs7wR7ighWDLaBMp8T0EV7TnlrCQGsN0Nho
	 M92VORyM4AMMAjyJ+G2JeSS8GAn9i51ZHA0TBB4rIzNat5VwrMyT9RVxuYNMNJse8Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=DRVI9VsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.5
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011005.outbound.protection.outlook.com [52.101.70.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3A2606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=DRVI9VsL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UPi46RhpjqISG1kuY/FW/as4s0KLonmuzPaM+LNOAKkpEiPHVPup+y6J4yMaKxrUsICZYVxzLBr1kAhpnezX/fZMdnE2mk7dkYYKL5ityplZLCS8oeILDymClcfkAZrIzO5v1K8wkp6JLCc/ymLXfukEMraUZDLJbb/4ouH7ocNfLiq3DwCYeB3Rj3UTG6cjUhwLEqDCPMyQ1iPWoXgNgDCJJFVJ7hwwwz+cwf4AakwK2YQPEpwH43MC8wSyOARVbM6XTx1dvIoGyz9Q1/auFRenXbN7msNHmrYDTGcW9aPZZv5H7+AGpRXwC+ut4sFND6ZUx2itRun5DyXX2AHyhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cspQA3il6t9So1iUwcq/VbA5gMJwDppYfxlDv0MQYCE=;
 b=spAtOAL3DaMle70MWvFmiF5qTyuU9zkPzfzHQ4Nzlv4aHcnCyyYcxQok/IjizGEhVstosRx8T/wgccl+sL2KPk9juigcmYdhJvhsHrNiAqcqvlrqndTawldQBILo9yp/kJj7M+oJsyVwTxZSYsD/FR1KtKhvlQ3l4RvSguzANGssS1d6Ky5idyMpOXOK5ctlllx3ah5mx/01XoVgjq8Rxmyvh1OIQ8oM0DiB3dzBQEGuO3/PfZLWIurkQZ67+KNFTJyMniQF44KjFqWLb9/Fn09xn0SRa8JrJnpYsoS0E9IhG/4CJ0mC2rMT/Z6CVOO3ksnXlpOBNWOf2Y5dGRqnlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cspQA3il6t9So1iUwcq/VbA5gMJwDppYfxlDv0MQYCE=;
 b=DRVI9VsLhC+MyinTVbd0+iq55tuoYMBwQ2T+Z39kcxWn3JOw5H8oLUVJu2yYZRW0ABSPNU+a1VUic43CgJrTIoeyjI1tzcAXc6Ol1G+4PihEoT96e5hXQPAc6o2xspMx7cXd1t8m3SXW/6kUFmv9nxwygE3K1/DWaThaF14fWlD3fEDOtF4LRuitx2pJb0iHy/8W2c8PwqEDfYm1TfbyUlLP6njO/1Bm9ILHifyPc5mGvvurJ3Jx+n8ROXjeQU7goxTGQeaWjnloegA8UaHH9iZwSUHlKCpD+PkuyKZh48DcmcMjKTwy9DwdF/qbxyHNZEB5bXSwDF8vBkXDvgmAJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by DB8P189MB0635.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 00:32:58 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 00:32:58 +0000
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
	Andrew Stellman <astellman@stellman-greene.com>
Subject: [PATCH net v2 1/2] tipc: reject service-range SYN sent from connection-oriented socket
Date: Fri,  4 Dec 2026 07:29:54 +0700
Message-ID: <20261204003240.63452-2-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
References: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0003.apcprd06.prod.outlook.com
 (2603:1096:4:186::14) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|DB8P189MB0635:EE_
X-MS-Office365-Filtering-Correlation-Id: 4df3c501-f9e5-4d8a-4a9a-08df519e2574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|1800799024|7416014|11063799006|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tnLJR8xN9YSkdeswHKkToe6Dbp6Vki3fWvUtNUUJT24TvW4dehUQz9RWANjEJT38/by9Y9ovHzy/cYXZdS9mbqW64tPROxMkircbJTieWvHspxv5/PBHFMLfLh4z037wtIjO0ZE+pvoVB1/P29+GRXDuNixedmTPBksOtvecoHqCIAiXWQznrDK499vuN00/lW+7OFbr+pSqaIB/WtFTxO0sjY0Dpyjo52nhAd4GT1rwXkfYAd/gztx69GbWIs8r9xIx0u6eUAIreNfP2lxz9OKEKevP5dVOlvldg3fB1cybJWnLlzXbQboJ/FvyjX2clUybCHBrAKcvgaD3awSPjb6LzffnypbjfFKDIa+sHrWgk45uztiDy2ghoL3YsRaxnBYC/kLQekjGmlDKKAkiUI0H4xwVtRNADsplXK0ryCck8HL3ohps/hccjfr9gJK9h2SGcSIuypFzDCg0FlusxcX8Zd3XCYQDIxzmBm/o4DOpNCgG6XtuhRv8W9wemCwe9DAYKEnmRJukrTig7uTlF/zC+MScfQTFca8tR6a29uhVzzIeneA4mIR6Sfmx5cWgvkb8zBSXTFwGxorjeM3RZPle081xp+0GKYpjhx6H+P0mgZ1ISWWQ8irAOWdR5fT4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nOl4fGvHdHdpwNYltELYYjitljJjUdd/wyMf+QbriCU6Vs2J5trlCtgxtfrX?=
 =?us-ascii?Q?kT9t71TTCOM6s4fT7ypRK4HHehQDIBu96is6FnZhS2+7+bX3qGMGVMD8gDk8?=
 =?us-ascii?Q?dnRr5cahkI8x/56uR5RVKPElw3pyBcHltLDR1wncoeIIn8m7/NdAj8n4QCmq?=
 =?us-ascii?Q?f2LSMzNyDBL1rFXUagaobJmUUqF73IbLzx8evVCX+v2tv2Hye108tqrgBhFR?=
 =?us-ascii?Q?ccFrmfxMxPDsoAjCoHCMHPImZmpJCCcoANbGsOmMQF8QAgCwqR1KV3eCHwht?=
 =?us-ascii?Q?xZ9JFfpCuBSaKRlXTraw2EAe9fRjNAHyZxnDS+ssRtHPL4Z/FZ7fUFBIfFrG?=
 =?us-ascii?Q?C5zjmDiaJG/Ok9UDSz0VzylOPDHpdLjixL8bUdf8HR2jMZPziVvIyc54Jmvo?=
 =?us-ascii?Q?e8ikbvvdMYjEcGLBknpHofx2r1nDbE1+xc6o6zow/AmLbPJNgorQtaXpVHBX?=
 =?us-ascii?Q?KTwU+cJaML1YnHynwmLc0i3nctShqipA5xafvZPDNcyV0cQqgtAYNa3EjJfk?=
 =?us-ascii?Q?WZXKk79T/gEWdbfqJbb0AcSKQxDCXehMQrBkvWlFjZ4pgqsX8XfcW1OddNNY?=
 =?us-ascii?Q?Rrzayc+xnwjlXCEjfJC4VGSgEevtwHsj52rO8o1kZhDnwd7XIIr6zYZLQzmi?=
 =?us-ascii?Q?fO2PbSCrKglsPY+HKTyfgY6ow1wO2/eZYfO8e1udXNazh7EdOb7JoiRXhG0I?=
 =?us-ascii?Q?dlp1qWbi73lFlMWo7bRV+EZlhdCVZ6hGjTDqy5W5L/JYGNW1/+QnzfKyOXmn?=
 =?us-ascii?Q?XytqOJTzcbOXJmjPJMp5+gXjy0yMPqZzKUTF3otnYPKycDGWwYSnfJWsAOKw?=
 =?us-ascii?Q?gxPobfpaOXfDWEzTc1xmzcCv/5GGLQI5N6lVSrl1g6EAp/Eq6LKz/FrWeZPP?=
 =?us-ascii?Q?NkzWMr737UQg9DEUFeIlTaCekKsIWLGeIkT8w8NDP+FzEQIf3MoBz6ABql9/?=
 =?us-ascii?Q?lDmjB580VmU0blwUY2TkV3wREdPtMnPesbDuM4DcYe4lk6fdOgVIbi5mI/sH?=
 =?us-ascii?Q?xwrINjoJO3fdz0k9w8CSG9m1f9GEa01i1fQITvc1+GSw+LCYPTD7LFH5tPzh?=
 =?us-ascii?Q?SVAIrnUp5Rkvs4k7Xpai/KQMNlqFYPYGkJVcEit9efFc/FDmb9xIe3UGVdIX?=
 =?us-ascii?Q?Lq5gvOiKsJdJtBAO54vi5mHJyZ2rbbyQrvil0WYOhGxkI8GR8x662tde0hL7?=
 =?us-ascii?Q?LcAGxrukxr6ww2KBELbj4nxdPDNt+aBw/wB7gQe6WKVW28zjt+oXKli+GJro?=
 =?us-ascii?Q?A3R2lZnpWywGJdV/3TZ+OkVVek7B4mgOoT6QYMcF3YV7JjOR7kW9VSz+956M?=
 =?us-ascii?Q?nq2oYZPLpxpMp22vjg1uhWYKa4RRwwVagYzCDjWWYDW4hvHKA1U3ORBZte0T?=
 =?us-ascii?Q?gvVDZwDi9U8o6p2giy3lzy8XyXIhR9xuMcBPX3Pz0Oh+H3FgR0/ILHvTJTQ4?=
 =?us-ascii?Q?cu9uC3/oI0z4Tk81sTFZ7UYm3o0RBrtcdLw9W7I74HYGuaHJG0AT7AhMrDhC?=
 =?us-ascii?Q?SJOSPRq8sW7s9TJYOd8Rws181KcFr+NFwPCxqM4Y2EH5zUPyvSSg16oBRdFW?=
 =?us-ascii?Q?MlzQSvrok3E3fjyxrk0ZYs0KpzWIWzyJA5ty09UC0+PZduxlyd3boE79wLFn?=
 =?us-ascii?Q?/4J0xM+cYQA9ThqIp5OxL39wICCBUlDRIKFIuMKWZFMyJVz7/jHZasyuzn7k?=
 =?us-ascii?Q?DFLIBzShp4J0qbfnkVkGYq219kWhmxlnljYzri6vVxiR9YZltsAxrgcc1AMy?=
 =?us-ascii?Q?dfUW5+/x89UIhYvpLpiLl2shIeQ4r4X6TTh00lYq2hc5R9dMBPIPATk2elkH?=
X-MS-Exchange-AntiSpam-MessageData-1: NjcP7KhtMEikOg6CdQv7FQ+djlDek53Tfs0=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4df3c501-f9e5-4d8a-4a9a-08df519e2574
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:32:58.5586
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NYFRvLm12TNWNMKHejRxK8zq5jU1JMEjYRTpf7R/C7L24SxU0fKKimZ3VEZsfI0Va16V/kFGLNFV6R19Tdf9+NCroFTGKgh/8Zns+EGo2b8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0635

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a client to send a SYN or an implicit
connection message using a service range. This violates the TIPC protocol
specification.

The issue can be reproduced as follows:
1. Run a connection-oriented server that binds to a service range.
2. Run a connection-oriented client that binds to a service range, then sends an
   implicit connection message to the server using sendto().
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by returning -EINVAL when a client uses a service range to establish
a connection.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v2: correct closed link in Closes tag.
v1: https://lore.kernel.org/netdev/20261202094607.219027-1-tung.quang.nguyen@est.tech/

 net/tipc/socket.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index c607563bb35a..4ed895b75bf3 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
 			return -EISCONN;
 		if (tsk->published)
 			return -EOPNOTSUPP;
+		if (atype == TIPC_SERVICE_RANGE)
+			return -EINVAL;
 		if (atype == TIPC_SERVICE_ADDR)
 			tsk->conn_addrtype = atype;
 		msg_set_syn(hdr, 1);
-- 
2.53.0

