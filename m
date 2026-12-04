Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344388;
	b=xG8YB6yk6nRAXlt7UsSvG/0l4dunQJSWOuTb1PeqXJOb8kQgB6yJmfVB6z2AV2BmrilW
	 OlBsdA7Tq5iREe4lRWicKiMCePOsn7ePP9Tb6bhGoYnlS3gakSzYCFchfPomn0QQjTAmp
	 E91jKwB/6ePV1SGU6u31WBaJXeQIT4iUDHJFodOt3pqiRWDpmhpfTSFQH73ZlDoseT2Rh
	 66JUyW2fkZ+HXtCxWaonR3IPpoYgST8ha9WheyPoa3WBLCarYIbfJ0/lYbNHdXTrFZYiU
	 Ri7ji9T9Pc3WFzWdUUZ/rGdPPMO61vab2wOqOjqB2sxJ4MR1ySHUdzgodrS568kj65Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344388;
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
	bh=mLiTq+DUhhjyizirOxQw5zhsFDYZ4P33MGb0Xg23/Q8=;
	b=sPCN2U6Vd9ruuoBWVDg0uemD7Abk3e2zDzsal7QeqS3qfzUIqkHhI5agh+PDYPCikxuY
	 6yb8skt04UgjUWdcL7BJtWW03kyIVCP4HKkT30GzRn1W9/5HjwoYyOo6RJrooE3Axg+Pd
	 Y41uVlAZG7cCsaf7V0o8BnxwAxKFgfIZiAdV+Mmk1BZ9GdZwgbIYB5swuY+lZ6jb6TxTO
	 B0njG2DgG2wRg5w7uNrM2idk+ZpiC8WxkQK1hOCM7+CgP/WnV1XHfIcaC5iRr09GZyJam
	 0pFyDzWjz2405hXCR6PSvKmHcMUlFn46hzrXbrpsdX0uugonkwoEYZ5kjbtAfdPw19g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=LARmygwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.0
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013000.outbound.protection.outlook.com [40.107.159.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F321606A336
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F321606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=LARmygwP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qMipyhlYJ+HwaxYBsC/nu0ykQymXqCT+iIUYQ0D/XxmQ/Io3YA2Bk6lHrBoKsNkriosff3bjUWckxye3WY89pITpG/WE3PYjIlnIJ7bT9maDLYoMmaQWO2MkbLyrAuVdBiHfI5LMDFj0mUjX0DXcYRqU2BEJKtojDMnx6k1uQ+ytGec+CSeqZD8V7Ms5EYEfSWGXftSd1pf/Ax8GURTcmwjV0bKRBo1GwIddfz6QLUh2PbNtALkrQBEWXiFwNkeq/BGd6dEsHsqOoR5mwonAlPrPAl6gBAA6X/qD1nasJ9XEQgqPjQ4YWCc23aXu3FZOPBFOxDukWOyr0DqDz1KaPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLiTq+DUhhjyizirOxQw5zhsFDYZ4P33MGb0Xg23/Q8=;
 b=kNZsj/mZnkhVNbxM1AaUq7ZPHo48erZHmfIXOgD5kXsIXTBtgUythkvXg25N1BVXQIGFiFNMrZbhLzcxI82rdRX5gvMtf1jRSYxw8TNrdtdopOplBphsJGU0i/84iKDsPsKc0LMwwBzNSjZWtKnWPfHXslbwdZ/OIx8ORGhCjLKTo8cIN+sxqF9r2z43UdkB8IwDzHrD0VT4NOg4m1gjY4wJLf5sAbRKa9NaVsbWiDyGNdqhp+nM5KwnNlHz5/Ojs4X86AHWc9VaTDgIW+nHg8lp3rAJlPmGk5wbxyVE3o2BHaUnnD00xoTCpEHzsWCPFl9cEgX0jVzYPdOp7oebng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLiTq+DUhhjyizirOxQw5zhsFDYZ4P33MGb0Xg23/Q8=;
 b=LARmygwPsWjIPX43oC5egsW8h23KpiOLXPCsuqAxDilBxW4QirY3TqM8uXvTUeba3kVyuMdwAQOOhSgKYViygXghW+bi4hsHNrQhNsH4LniWnfKpRUPU8GKXWaTZs/ChcG5zR7oZefD7aaGLO6GwcpIDHNgQs1n7fbYKdqxdiynadyTWIjBPskMq8TMJdbL4l13B/tCTUpVKQCakQnwh2AjMkIEmUrEX2P1wDj/6v50hp22bks16sXFckqvv4sffiw1gzkJ++Dk4aCa/SxLkN3jjwt3O9v5KH/0X9JqiTtttmQ5gcASvcAPrAvpmOZvSx4dpl3aRi7R1ij1dqQIoPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by DB8P189MB0635.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 00:33:05 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 00:33:05 +0000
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
Subject: [PATCH net v2 2/2] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Fri,  4 Dec 2026 07:29:55 +0700
Message-ID: <20261204003240.63452-3-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
References: <20261204003240.63452-1-tung.quang.nguyen@est.tech>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0009.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::18) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-Office365-Filtering-Correlation-Id: e97b4a34-fb22-42d6-b64b-08df519e29c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|1800799024|7416014|11063799006|261009223027099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	cS+NxU4p/f7+MbVDKWh9vA2abxtzqOfNpwcYZKEmxtwRnbz/2vqnbgj0H7Ai4lBal46klw/qJc6uGaWmKxDHYu0Tp3GqCOI4+BwO14cPJKwxXnifi2AjkDQtb9oloZUofulTglxvTdYZl5F0jZNoPAjRgyU6tLZFVSfTdv50eue/Du0y2tR7jgPT+M9FlixnbHB1RBZoNzA+a0C4zaL2TtGvAYxdkHstTtEVxLlDULbkOd+LRf4M1rQZ3BUQSjnjFukIjoOsweFzoSWZbBIe+GBz1KdVqoXUHk10yLP0PiWUpkPjHKokBz1nUFSub2FPw28KMRyWAULIpAafWob3v88Onx+46Q5y+N3Bxr5MF9FT8k7Q9+k24Z7Mv8Hs0jo5vjp3rIqyLM3ViovDxgmj4ydsYyp1T76XNt24HKiR6PqNQWwHG3DB+DnV05lxKlY3La15SOMz0WHkMeZna2gynUzYcYXEp+jSllnLvecz8/8Y6onC5chskgmmfYgpZVwsuay2H/lqjPFWwbj4upWBspi2AeeQCgJEU+rbkrirojwhX1jWbw/l3QPAIlSjl9IGIte6ZGU515haqV+Wv6jNRmcj4R5J65fWMCOlE3BiJLnxfRgEXgzpVUkesgMccQMp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM7P189MB1137.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(1800799024)(7416014)(11063799006)(261009223027099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?axf3yGt+wmbQ4T5RZP6gn0r2D5LtVVRr/rRqM9mjWAeQ79amMj652kTXvTch?=
 =?us-ascii?Q?qvT5swsNakpaA3hQ8/PBTvaLiI+61txlfYmba3TgFTLnCcRQ29UA9f3hfskE?=
 =?us-ascii?Q?2+698CSF9vQTX6xDdf+mW+BYMYhL8nEcfWFmMzjCfpvBMcuAURPBk4h2WWjd?=
 =?us-ascii?Q?AK8nE4PL4wb0Oyc5qXtdi9EdPVq7/1ZsKRSDl6jBsojkVwFNMkfQac5n2iKO?=
 =?us-ascii?Q?iRZ9OqTZ3ycV7ryp74/dE1p50Pq+RN6Xb5S50Vn8Ap1c+sF0y4/bM2V/e6ib?=
 =?us-ascii?Q?J/LemxGptRACBH7k9r+BKJSXP1cz/3KjhALFkL7bVZr0dqLG69cCIKir6rXa?=
 =?us-ascii?Q?5ssrDkO8uoaztCam5Wdha7g89wTt12lknd41vL0eDOEzLuw9oIN5Np+2MU0e?=
 =?us-ascii?Q?IHW44syshvjVcbGoc8/vBRdiPWpfnu/7VeJS8bKGMByNEVVLB7qA7EZ9BtHT?=
 =?us-ascii?Q?zEvsbmqGbUTCTht0jfFEXdGzaibj6XGkQOr1EUI2xLk7WiTNfSWpJoha6ocu?=
 =?us-ascii?Q?TO9DmcQ9RTdG7j/RQiWbJkuE7JY7GmFfRyWps/xfAjTFbtQKs5Jwmjecg3vD?=
 =?us-ascii?Q?VJJ677hHyIHo/3Wn6icCO16XuZA/O2mcucMUJ/qfAV2UKMHGGpchCVrlLWwK?=
 =?us-ascii?Q?/Kb0+XEnbanq21HuwlBPVQ/Z408MrpWnq+YsSaNI0QCkhOvH/kUK2JFACvgm?=
 =?us-ascii?Q?egimCvnQfrxBjc3D5+RGy3TFLKzdFY2DMoEGEAdGlrRZJ63dMqf9p5Zn34at?=
 =?us-ascii?Q?zX5vTUHNSdzW1IbwgrX3L8X7JJKZuSEUqAvFXtdUjKcUamIxCRFkG3JfBgEh?=
 =?us-ascii?Q?PDMRDoMzC2gkav+wtlrIkf5VDGVleObK0a8zL7PWFIq7mdq7s0kpq1FE05um?=
 =?us-ascii?Q?Rr4FQmfsmRcsO6Y44iLrZM3CkHZLONH18RSVxdzTBk1eAGUWhz1LGS/f6oYu?=
 =?us-ascii?Q?/R7FGhGHfiIH2ytH3PqI1LInfJQPDHsKCyvs53iO4+bK5k2TRBg1uLwXpbok?=
 =?us-ascii?Q?i30NXnj5rBlPmc5SwWJAw3PZKU8sIg1ouX1m2QgQlje9/WqeGw38EaWcuDwk?=
 =?us-ascii?Q?jtcIDEDpgFDy6Xmn5LNNqlxDU3T7rAfUN4k1FI3CMe7o81ocyY5kjGPEafeS?=
 =?us-ascii?Q?fSotn3RvYXlqBXBTr66vSdaN6tshbDJ8B3YIQ+IkvxE2nLcKMN+SyUwg+bai?=
 =?us-ascii?Q?NAVr+3fbNkF1aNAfRuJDnoBIleNaQkChzwqP5+CbaUnksT5WcpCQoblKfQQd?=
 =?us-ascii?Q?lTUihyNfZAgDvaLbki9nDv/ISgPu8o6km9wIpWtkDK9qgdmWrSf4Iw1pI6q4?=
 =?us-ascii?Q?Q3yr2SwFCBS07ryMNO7VQ01dL59gm/yLCjLxoBa/tm/6XRx+X08+90uRnLkG?=
 =?us-ascii?Q?o0EjC78oKBpNDhclRZMh2o25l3y0DFGgbfkNYc09+XZH9ZvXPX3SnLgz49z5?=
 =?us-ascii?Q?v1fYVocuYmiq//OcNbSkhNc6dV62Qf0/mIrVb7XvT5yBum7hivgaBR+OX13H?=
 =?us-ascii?Q?ewDWgmS8hj+yTdSYc4FJ4aGPkQr9f0wUtecJiJLSsyo/Abl8xflJVTE0V6TV?=
 =?us-ascii?Q?9kM6QNbO3sjqtLzXY/g3dgIO9pCFqNTx4t7eQXrzxOexaQgmzcYjwe2ZcI48?=
 =?us-ascii?Q?3UG6TeaGFMFlVjB0PEvCPslHlYLl9ScuSO/6JMxyjyGbX+g3JXNl9bfz0L9o?=
 =?us-ascii?Q?BQgsFFDDLKm7U3BeXLSDya/k7Yd08ilmuZTwR2K87ct6OymyjyuNSVQQ16u9?=
 =?us-ascii?Q?nQINC7QJZrePnkhVDvLlczBHelWzV7nGgjb7rrlknuqx3QNFJP7ldrsYZcXp?=
X-MS-Exchange-AntiSpam-MessageData-1: /koojTr6AUsXSJvrnO5yfaBMQ7FQ+YQIGHo=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e97b4a34-fb22-42d6-b64b-08df519e29c9
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:33:05.8223
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qvAQx08ji7gy6loeCChJJ3RQViusesA+uXS5Q1cjYZ9yvoaMTjrjdGrc6ni7rX6Q4u5bck2L+HeqclhhksK0segxGsxWxpjqG8y9xs4w76A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0635

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a server socket that is neither
SOCK_STREAM nor SOCK_SEQPACKET to receive a SYN or an implicit connection
message. This violates the TIPC protocol specification.

The issue can be reproduced as follows:
1. Run a datagram (connectionless) server that binds to a service range.
2. Run a connection-oriented client that binds to a service address, then sends
   an implicit connection message to the server using sendto().
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by sending a reject message (TIPC_ERR_NO_PORT) when the server socket
is neither SOCK_STREAM nor SOCK_SEQPACKET.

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
index 4ed895b75bf3..e606954fbd2c 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2379,6 +2379,8 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
 		hdr = buf_msg(skb);
 		limit = rcvbuf_limit(sk, skb);
 		if ((sk_conn && !tipc_sk_filter_connect(tsk, skb, xmitq)) ||
+		    (!sk_conn && msg_connected(hdr) &&
+		    (mtyp == TIPC_NAMED_MSG || mtyp == TIPC_DIRECT_MSG)) ||
 		    (!sk_conn && msg_connected(hdr)) ||
 		    (!grp && msg_in_group(hdr)))
 			err = TIPC_ERR_NO_PORT;
-- 
2.53.0

