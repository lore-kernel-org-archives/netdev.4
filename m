Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796620553;
	b=kgR4cfAoJcJw+pQ6a7qZTw6Vs/8ZwG8zqvurRnlSo4rbnwbaACj/6t7Ltj5oO5vh2iJ1
	 e0EpnjHvB3q5JDkBCqHyBiav3K5SijJYjCm9XZ1aUaN3zg9WDHWtDK/MXixTHvTXNqUEH
	 ZEj64coZer7sp29+UQLnpWZU5vKdQN+MYxyP8LuXydiwni0fnqUCaXLX13WgV6Ga50KPy
	 M0Emz8FOvwUkK39LAJGF+FDhaMYQlPm29ToFMU11Isp3dqoA9NG3M/LNyun2XDB0NvBei
	 ksiHj3dwMgLXDNaRkkpnbBXbq1zTyDqj15lRthrylkrz9nOhcpDBOQz+7yy2Ze9X/dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620553;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=fVsVWjFswE1194q2QVPhNLcMKnHB9uPF+EKlrjX2sGM=;
	b=zhsh9F/TMEx0JhBdn2MkPj9/8YyLnjRQBDx0Mr6v/D6Ao8GS1VVBlQpJyQJd5dTLz8YZ
	 MO8ODav+cRCIAp4LMTy/WvXbQFcYbzvExMygertX2gm6SHmReRXjlJ1hyWB4VEGZyJ77E
	 z1oOphJkRPFHuxf6Ecnwbt4XfM0kq+PvQHpN64GNoDMLLN+5AWs8kHwRt1ZWQUfOTh3CD
	 BNFjmuyXPRyGPjvsDFhUEZuY4v6cMpSZUJ0faPJ+mXmJdP1mzGHQN59gA++zZnqqZBPyS
	 QPqY49izji2PXHWUivK7dk32D3QyrmRv4Ok1hFeE53GHbx0O9+f9occDvRNOQKkDxzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=BIv4iUIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.49
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012049.outbound.protection.outlook.com [52.101.66.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044D8606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=BIv4iUIW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=paRv6HN81mPY1ypVzF883OmfyuMEyUXVOA3qFncLw+OxkCDwclvAWEF1U3WYYcn4gGaU2RBHVW1OoBRKffyhQqmzkbvar4SCrF6KyL1cisQ6HHZSCLdjAdPWtRHHpyN3HPsmF9cjLpHcUXk/r7uGw9RsujkXljUWS1YfH4QUyYbvjZEkpDvVqx0bGWR+DUssXl5tMtqC+65eZAU6Zbel2gXyiucNdhIpzmlx5kISzIKz/fCEqQNC5sJPX9eGVitLDFEY+ig7rVq0ig5VgDshfTzgVihCNbutAU2c0zKQsUfa78odgVFF0NHD41ObQMrguhzHm6haTlLh3EzZYvor8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fVsVWjFswE1194q2QVPhNLcMKnHB9uPF+EKlrjX2sGM=;
 b=BLXVas8k1d6mFbwXvE05+ZwjeFwzZpBSLSahOsLql5wnWv7JzMG2RcWcPc2l15eOZgDqtlrfdynbgzv4keU7BsqvrkX85+Dh+tfDZBSUZ1V2Sf16h8aW3sr+PmQGBT/GAzOvoMJSqKhP2HUcTPx6wHfdOzFtcO0E7CUxUGVj7YTtbF4mM1ZWDTFGhTIeZ++X373eWb/nO5eiB/rTgdaSnlx15pxQLrksqDVTd4HDefMHmLKPetYNqDHWjF73t8ew/0LHWykjrzM+Bfpah/hF7LZV/Uz1UPciBdBNYbdqQVbTk0vdf6yR8/5jhQaD1lU63AhNqhT/gnsoA6YsYeHyng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fVsVWjFswE1194q2QVPhNLcMKnHB9uPF+EKlrjX2sGM=;
 b=BIv4iUIWtwh68ZNZLCW33XZYKbRHr1Mfh8APKJF5swJQ3Nc4G6lMylKpFdvH6jNu2PygCYWd3hZZxBdluDGMlytMygvCNmW2zCLu1rwNAR6TBVgcfniNes0jNay8gPQTYm0V3XV+C1xTO9Sjf6Sur618MgmmHq+BUc6vLDdSi5qAlWgWCpxqIfP35ZGKCtLsOaFT3LidCq6yvdjBWKL3WdM/sNO5hoSt64Og+wOvyLXilp3FXnqPf1SqZwyB6O+Oyk3lGXZfN2EHZkhwnEbmCbwSLOY9BIFH8a5L+X/4Wpdo5xtCmR6McvKpYzgsJEXh3a4K1eBQCQVwKm7eQ+/gWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:17e::23)
 by DB4P189MB2312.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 05:15:49 +0000
Received: from AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5]) by AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
 ([fe80::86f0:8ce1:a437:b2d5%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:15:49 +0000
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
Subject: [PATCH net v3 2/2] tipc: reject SYN sent from a connection-oriented socket to a datagram server
Date: Mon,  7 Dec 2026 12:14:06 +0700
Message-ID: <20261207051503.97059-3-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
References: <20261207051503.97059-1-tung.quang.nguyen@est.tech>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0008.apcprd06.prod.outlook.com
 (2603:1096:4:186::23) To AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: AM7P189MB1137:EE_|DB4P189MB2312:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5455bea7-daa2-474b-b5a8-cfea374eef0d
request-id: baf7aa0b-80b4-4b4b-7389-08df542127d8
X-MS-Office365-Filtering-Correlation-Id: baf7aa0b-80b4-4b4b-7389-08df542127d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	r0pGxS186BWLRtoQkeooXpz3eATCwZft7QOD3hFJixJsJ89TOLw/FhwqN0Vt3qVfZCtiTzzyHZA2zVwNojLT8JQI/7lcY7jNcCy/xS2nRw+Rs2HsG5syZfOZ/ZzkoYBe5WORA+qICN/TdX0saAY00ENSMT1vro9rN6Oox6k4mMwJQxZn+028bEHC9LKyqp2CdbNN7x/YkTBdV1zJOyQ7VN1558bmS6jUqbQKqre0IX3PXGaCr80I5AojeflFLY8kfrwhCSz/6Pk7YYWxdO7SSBlziuWAkY3YI9OcTL+rbF9gms2KKC8DNarF/6TsLtkEXs/nTtsK39wEL8wvcG9Mo5mCC5OXIaUymdXwtNEJDYyk3jeffrvpItBfFrljZ7n+cxgADsOTZy9xvtTcJprKKzOiNcqsME2NR6SQimZa73TaNfv5qPSF0Pfgg8Okmi26JaF7OMvU+Hql0tjF4YrrJqM/12X08iGUCWS64FC5+qiMs+ekr07e+KzzSWNkrti2AFYjS5EIteSnYZpxdea3vuFxWNThLfxp24f3+WrsNZN+XuHYRewPz5ES1Cy7GVQ63bOZgyOfsrtlfI8HwvCzdX4WvFJLGbjDSyHNr3igTJQm58IjESpni26hQJcARNf3
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Q5zSz60QyywkTTUun3GqAdu1o0wUMV5diTFtQm++0RiIf+fB85OH5zf914pY?=
 =?us-ascii?Q?NVggzgZerQR9o68oS1EXHV45XL5RXpmBlPZwLwpy4rK5BAwgGeLncsR/9Q0N?=
 =?us-ascii?Q?6VO35wKAke618iheffB2CN6AIVQlitEHv7FC+maXd49hOIOdXXa27mOfPj0G?=
 =?us-ascii?Q?YND85gTUbXzbF7qXbxFTwF2O4iZ+C8LPkUN6zVmRcpbqeDBHD1hnxHLii9Jr?=
 =?us-ascii?Q?Tn7vRkzI+Dbvr+vzDdoulH4UvsQGjtuVXbHN000wdYSDsU4OELZvSgnv0sbW?=
 =?us-ascii?Q?zUjM3/c0dISa2FTC4eUa6e5uAAMkMSqHCjo2Fl09HN5P7tFh13FpZHYxRFb8?=
 =?us-ascii?Q?i65jiWqeHNtgSEXj1f59+sp7zuHDIiQKyM5bPkIKkI3oUTY5xpywgs1rF9OF?=
 =?us-ascii?Q?z5arFOHpj8pHEQUEQ77AIu0dsRTfbyGrBzkNXl8fuPMLtyEU6oJdYl+0IxbZ?=
 =?us-ascii?Q?39CWjENCIirmvy7yv1JO919V8V5/k9bl2TtHOtxRHyuPz9GURt5+cK+gz0yK?=
 =?us-ascii?Q?4hl+jZVBzEuR63rLdxu7L9REwkb7dzOG4fFgPUZUIk1ECHqL5dFtLKIDI+NT?=
 =?us-ascii?Q?sWcQjdfVHY3rL7QPqxkHWLFowKmy/Vc0aX4iZaNr00jryj4jxL+vYVsDOMOD?=
 =?us-ascii?Q?raY3cznxCGY+wUz9qPJahmwyjy3oVVSd9WdAjWtp6r5IyqnobHJ3hX7ZuX0B?=
 =?us-ascii?Q?ylzuP9QWZPxqi3/XwSBb7XRju65/YjlGf9aJY9ExoCKJyU+iPtXs3f/x+f/3?=
 =?us-ascii?Q?6wsdB9dHunOyY+mjhdAmgRZvAxJFT8eslRN72UEG4GOGr7DoRY8C/L1etqzO?=
 =?us-ascii?Q?TXfjdntyUVbiLFwEPw6M3zPj8bHlf2AH5NGiVosmY753UYwufg2o0MQeS54K?=
 =?us-ascii?Q?R6j1Ka95ZdBLQ2f1Sy2DWXHqtHF+PqzrpgeX9CmCAwMbMthIb4osVXOs7za/?=
 =?us-ascii?Q?j9/XhKQVcyVKdi7semHj6+uQZMTfDv56MjgUPMXDe73ULyYJoSlL9QAGBuQl?=
 =?us-ascii?Q?mNIHGcOSFl9R6rCg+//sD6FoZZ/L2nWVzaNcSlvcx1QRDya2sW+FLZdmEjQC?=
 =?us-ascii?Q?M0mLvxkAdiYC+IWWHTGHzY9+Tvuy/TsjoiuDkdRaK6KPbN4xB9bSWO+EJ8do?=
 =?us-ascii?Q?WSabxZwFlXrpyr3J/DLSzZgFVeLVG2P3oL7Uv6c1RelwtOyjrJ12a1z78Ywy?=
 =?us-ascii?Q?FLORpGZPYix0umIVSEVVVEhSnpoj6mFOMHNwxJbpE7FvKWSFqY7TGE93w+sn?=
 =?us-ascii?Q?KoTfpTNvuwaM+5vjGzcA9LjtmTXS5CMStOay9Y2Ojya5PhXfhyxIqFw4o+1q?=
 =?us-ascii?Q?7amyf2VJu6E4gQaLngObXYneM37vltE5ANUak9MwM25GM7avN41iOAj0KgDP?=
 =?us-ascii?Q?rSVt1zythWBcaYwoDn0XcDojChLYyxDH7LF0kLsPUkyShkbgm+Rz3sJ5Pb9n?=
 =?us-ascii?Q?wP8ZZVHhoh9/5FffdbDDGoc/ziPmdVfv/YhS+r4XdTaGEHhD5Vjyrlk/tCv5?=
 =?us-ascii?Q?dB8han8hhhspL1uRqqj93UFY1EQBMjrlxv03d+9pSBFgBXxFXBDPG+DZ4vXC?=
 =?us-ascii?Q?WgKW4uMnjHRw01Y3ozi8TfWNhd/SwNpWiMvJBKjcqyJSOn9V70yZlRsGC7Xd?=
 =?us-ascii?Q?KmfbBnBsPYrxMt5uHGmQgqIs14Ok1faBhLEHmV+YGpfvZjxzAcn/aLq7Mj0X?=
 =?us-ascii?Q?bYqE+A3ZPVZ4PD8HSSNFYSaWuWuwRZvgGRQQ73+xthkFt4NbdRABm6dxJqG1?=
 =?us-ascii?Q?hlyruxIVqc8wQpxFBBmtbKefrjrhy3TJ1xUUc7hIOW91NSSQ7eUcJNDW0lh3?=
X-MS-Exchange-AntiSpam-MessageData-1: s0ZLbkEdRuZxvcB+io1WqdDy7eRok/KFsPY=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: baf7aa0b-80b4-4b4b-7389-08df542127d8
X-MS-Exchange-CrossTenant-AuthSource: AM7P189MB1137.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:15:48.9745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jyzf+Onv6+iCQwQmv2ePrazQ/URemVZzI2x2RrN5whFopDw/eEGGPbgzc/kkPdHc5hHo8KxK3dEsNnysg0VzfVO+D9Ad9lrKNI31cv0uphs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2312

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a server socket that is neither
SOCK_STREAM nor SOCK_SEQPACKET to receive a SYN or an implicit connection
message. This violates the TIPC protocol specification.

The issue can be reproduced as follows:
1. Run a datagram (connectionless) server that binds to a service range.
2. Run a connection-oriented client that sends (via sendto()) an implicit
   connection message to the server.
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by sending a reject message (TIPC_ERR_NO_PORT) when the server socket
is neither SOCK_STREAM nor SOCK_SEQPACKET.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v3:
- Correct step 2 in production steps in changelog (remove "client that binds
  to service address").
- Replace msg_connected(hdr) with msg_is_syn(hdr) and use msg_type(hdr) to
  get message type in while loop.

v2: https://lore.kernel.org/netdev/20261204003240.63452-3-tung.quang.nguyen@est.tech/

 net/tipc/socket.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index 4ed895b75bf3..486620193a60 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -2377,8 +2377,11 @@ static void tipc_sk_filter_rcv(struct sock *sk, struct sk_buff *skb,
 	/* Validate and add to receive buffer if there is space */
 	while ((skb = __skb_dequeue(&inputq))) {
 		hdr = buf_msg(skb);
+		mtyp = msg_type(hdr);
 		limit = rcvbuf_limit(sk, skb);
 		if ((sk_conn && !tipc_sk_filter_connect(tsk, skb, xmitq)) ||
+		    (!sk_conn && msg_is_syn(hdr) &&
+		    (mtyp == TIPC_NAMED_MSG || mtyp == TIPC_DIRECT_MSG)) ||
 		    (!sk_conn && msg_connected(hdr)) ||
 		    (!grp && msg_in_group(hdr)))
 			err = TIPC_ERR_NO_PORT;
-- 
2.53.0

