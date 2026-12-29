Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512562;
	b=L+G8OsfUVExYqF3qCP726iAlK3i2xvkeyhs1qgNkQg4w9un+1cVW1AsfQyN6RNnmNFtJ
	 u4WTphg9W9i12j86QwlHxf5Pab/2wZD24eprR51BGc4uW0PYhFAW1VDVvBcYX90HBB4sF
	 fAKappJpqpTKuq+CiWKvmFrB8IARfmgjWeig3mNK5gSkgZLeSvFYjWrUnFAipqOb94Fxj
	 78bvtWKfwbzAPZMkPO1Fso5QBgmpjrOKx0oMJE3a2jPAtilQALle1X26K+SOf3WANQlSj
	 JDNzQmhuTgNSED72W/isTGKjMVmPiltbg1Tk3LK0WEe5q9daylfg8Y/FWVhR68ohY3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512562;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=k851CnYJBrVazE67nF4WQ8hx6PICEAYCIy1URjPC3U8=;
	b=ZsTjk2JYkebC2XztAF5T6uLjlkDSjToQ7FThaap/D5FxljdnvYslsdmuxM4pmEk6ym11
	 JAxk5JdDbNfSYqOOSzYi5zM/OI7MISv07gmC5QGojVEU0RQmRTtxNFgCHqBVmUJFxfZhR
	 qEuwwRn3lmQwiGVa1VpbstG/C7qdt9AgURQzhIya6jA2y1AeQ2kPS6y5l0CRpXEO80mTg
	 8RolGCj3ke+i2nfSmpaPgGeUsVvSEYcrPZQzDGv4aI4r2zUYjb4vSRYxjJ8J5tG04NN+6
	 6bwMf8ASOBTLgcCL1By379Vuv2DS96yl/S8kJQJMiN4g8ldb/DV+Cw3yz0uie8nXxXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b="S/9If5wV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EF606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=S/9If5wV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TEv3U6sbBOjUTGOp07fGZKjDWloVwq86LKWM0ha7lsJVBUWNTdP6N5PJfdILL3kvl+PtgOvOSdTPy4ntMxtZrF2nKpYTN5TgbSuYNLQzr3HKhC7KVWotIExxg3r2JhjHlZjnLHezvTolnYOqrV7uSUURfe50eC93M3iFKluYAc5spm22EDivSzusVjVW8DGFawDwYOHFQmd0xT0aJljSnyCIDrXnWP8t7oXyf9MPI1SqXlGXpkAZQUG06eXkPG70xhJGTAAjQsZ8WJRmUlnKWarSEOqI/iIUUE6TWlLUzRbIXFjOZZYYbqaZqPTaVfpUl4QW/e5+giM48aG/0AEzKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k851CnYJBrVazE67nF4WQ8hx6PICEAYCIy1URjPC3U8=;
 b=Q8b04F4daoN4iNs4t0iYS488HuQ5vW44aH0CgYjlwp6HIv4VQR/pF66QoaocGFA3jjfxKhaIcZy9IDf2PBCFWoB/cTTqziZvPrsi3hoJfOEbOw1ks9rNjhGZZ2caBL21NzWBB3Fm4ZgCAcZ6CqIYKjsBbxuNFb4wuHnqyX943QQmp1AzM9i3enzzl5NsQ9lVyZiQtgkeGJto5PiZkJsVmY7YfeAOKUuDGHVJPjpl1EsPnmh/X145kbYR4T+WxIUEn2XA5yp7ktTlXM76smJt5Tx2ItaAnraKDMGvJc232D7tGn7S33N37cqsDZSQWywOIHiDQxrRoMwvAkwF94OOMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k851CnYJBrVazE67nF4WQ8hx6PICEAYCIy1URjPC3U8=;
 b=S/9If5wV+86zdf2igRaeoFSR6+RNOLEn29eMxk4pR7sU0WcisTcwu22Ldv0voHQWj0rRephmTKwoiSBCINr6MdTQalQZrvpSEUwxNrURJD2cUfEYr8RlIws/TrUwIHl9ki0PuNu9xfPI2hl4MyX3utn/3jjSmmcA1YLJpT285Z3PuFha8pxROq6S5Xirhi49jn63fxeHyEjZozln3c/Sau2B6HtMtNs+4zy4YwEKHX5deE7ZHercJYJxyafZRZfvqjtkN4f8pz8F77xce3GxcJz/CkM2OmkQPRMRQltbcel6Lv7HiPTcmvDb9SnFUzLRSbfELwtIkQoklqdTM8u9sg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 PA1P189MB3649.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 02:49:17 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 02:49:17 +0000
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
Subject: [PATCH net v3] tipc: reject message whose source address is local node's address in tipc_rcv()
Date: Tue, 29 Dec 2026 09:48:25 +0700
Message-ID: <20261229024908.69105-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0013.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::12) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|PA1P189MB3649:EE_
X-MS-PublicTrafficType: Email
client-request-id: 62a6293a-48a7-458f-b7d0-da8b1c83da59
request-id: 2a5aa1c9-f8f5-4594-1c92-08df655654cb
X-MS-Office365-Filtering-Correlation-Id: 2a5aa1c9-f8f5-4594-1c92-08df655654cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|3023799007|18002099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261021135927099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3fZJvA1r0fOyOo0fpunydBU4FlPR6HKaT4en6LiThb06yYG1cKmRNyTovYsdqdIKZXIUn4OeF9Ra0cS8YnIXQQ2+0hUvxcVvlsn+rOvESVFSiuKlHONBUgrXBFVIGvd9e0b7R8uKZ7XoiFq2mP8nnkrJVMBYVGVKhLgPF99JnntraxiHNFRmrHH3jSL8f+l3mwAYyz5jdCOuAl5pXyDz+72fKNr6MIibcX+bmZTTncO0wXfFMUxH9HJHPru1G/rMJOu0N/2bUioYiyi4YjIzDTJEPqwnV80b1RITvVQNKxBv3/09XvITi7QdjqlUVY42X2NHHpkuJUbVSbdYmEpLFyPCDILVRfQZIszJt95Ky16RPNrEgZ9DG3u050I9f4SYmAnantNyz8+2M7vNdV5cQ5eF4o7OHIuxUTNrLd+pVncYgMPvVBP1PhhcsHLnec99cijwTCjrzN19S5JCxFVVVIQrYaTraTiCgKc8VxP92Iknh4r8nSzz2gTZDyQ9d0FJtAQqk+3xUDQtCAnzB9wQfvUdLSntY+knW4o6x8Po0wYg2dm/IrXWAYQcZ0nuQW9OM+/yPEcp63F2BzIrE6cf2wr7lTtpGlh7HIiXxDGykh4fdcoMpzzJa2ERO7a4xc9t
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(3023799007)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zEeaVx+uRre9aRR9/MyiB8TW8mWg5F1mRXZH9R6SKP1AMiYBFf4O45Ct0yZf?=
 =?us-ascii?Q?cYZxhJVQubwIXbPvBN9U7MhuR2gElOAh+9kBkWjAOnlxKkoBrmADmHGntl4v?=
 =?us-ascii?Q?wpu3IkHuNN0AAFr1T4fBlITTnTU+wBLqXPl26/UqirMkwi6iT8TxZHfxdOCZ?=
 =?us-ascii?Q?cjepMyHn+OoIbbwrwTxzXuR+I820hWS3BhHJIWIOEatVtQZxwcH2rmUMJ4qP?=
 =?us-ascii?Q?PnMkKhCka5QRx5aPu3p/2w9WyAmjo6b5FXkcw30SMqDCeJEZW8i1oE7rR4j5?=
 =?us-ascii?Q?ciS3t9h5dg7JUyacTM+v94ECmVooxUpwLXREZZFLKUjZpHnbfuK9wpN0ayX6?=
 =?us-ascii?Q?hLSsQnRkwtzAx/f7TPldKywKrP/TgZzBBgh5NHDRNVZI9dDSlxJT3z+dabnf?=
 =?us-ascii?Q?tHKVLr2/+7kP4vD5Sx/2SER8efhmeaVOLWg8GmRSDgIUMy55NpRYlgPvGApV?=
 =?us-ascii?Q?1ovTvV4WcTDEXAeelAuNVLkHSRrQR4AYuwT4di/bMPtMUuiUZUFj58dH42uB?=
 =?us-ascii?Q?JEtW4mi/OMdDB5wuFPQP2iR2YDSCUHLqyCy7Dv76y6vZDwP2IR4aZV8EfT5b?=
 =?us-ascii?Q?L8/gSFAAmu60Nvh/5X0omEH1YErQ5oyKWwuCe3d0ipguP5uT+G9jNmcVHXR6?=
 =?us-ascii?Q?p3uRZ571YHKyJUAtu/uoZpu/PhF1ZeFD4qsJ+9aqWPYjyUOybjI93h1B430H?=
 =?us-ascii?Q?5fOKzsJcRJKyoJZ3YNIoJi+T6kFYutXdjo1t/rmpa6OBLJNnAq9F8yna8Sis?=
 =?us-ascii?Q?0PzaVYri3xxXsZEiKI2NDT+108PzOWuN/R3GIZ+57eX1kh7epA6MGbCUYd2s?=
 =?us-ascii?Q?KSZL+s5zBUaoDCxyQwsKH2mDlhucKaE5BwoVH7upHPTa7AX0B5tg0mYAVu4G?=
 =?us-ascii?Q?afNPps/IG/LZnSqn562lqhB/JEZuT/8c46UkV5h0VxvROCqbWljA8nh/+yEa?=
 =?us-ascii?Q?g+ZpE/p7/nrEpBVhRiMiC3MAqr437cIpu6zCFkTQuwy+YKZobhRxEYIl19GE?=
 =?us-ascii?Q?h+mkly73MpQFxuHaJ9+Af9m6XUf67lP0k3dYX07HdBeBUl6JBssYEUoAD+j3?=
 =?us-ascii?Q?Agz7OTSAzVkFQDaAwbWEU+OAU8BoBScBDAkStl8sICog0i1MduAcLrz2zlEd?=
 =?us-ascii?Q?WytgCJGsZbr1OXu5TW3mC/2TBOuxgcYC7E9G5qAlcb5NbQc2DRZCxtQpECCo?=
 =?us-ascii?Q?/rWkmMciB37Uda1W4FTdIBTPfy7Pet/nWVnX3PHhWf94FXqxe5GKSgl+w7cv?=
 =?us-ascii?Q?5O5nMnA3ZMCWoONPNNTlQfgl9YyF6ooRgBemYL/LfwPP6E3jpUCaTCHu++GW?=
 =?us-ascii?Q?pwi0kp0EzXNuCy3NpdSGlWCJWWAd5/3IN9p7/5SKBB6zUMXYymMYW6ei/mwl?=
 =?us-ascii?Q?s9l5s/2ckQHAesxkpr6OCVthmrDY3vulasjVx2vlhtfq1zY5Y5JMcOkWasHq?=
 =?us-ascii?Q?P5zZjRn7/Jmc7oQGWAgT7srEPliC+IB6fa7Luzyxn6Te5NDfGrH/Nz9uV8TQ?=
 =?us-ascii?Q?UUzONQGoTRNj0wnm22GixQkYv3i0D3kaExS5RUV4oud1dpKBnjp1emSIq+dh?=
 =?us-ascii?Q?lezZFphJdSy8cXQwXnrdBc+tcV8b+ZrH7FMxe6Atd5x/k/NzgSeBAuWKfncR?=
 =?us-ascii?Q?DidbUHGjQYWJ368kH25SzCwI42L6AsPyHkNvraSElyevB6nk5bOsMRVJ5ET3?=
 =?us-ascii?Q?g1RZjQQwpvgTCj4pqgwlx5fO3nm5bnLEZW+jl1EWxSAupEb+0gvhT+f6Rib+?=
 =?us-ascii?Q?jScd948oww=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a5aa1c9-f8f5-4594-1c92-08df655654cb
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 02:49:17.7884
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PEdOPnYESg6uBdTmFjRjuDxIRiIGEaCq7QhUUhVUoKfBsidgp+FnBCiMioEEj6/9idyoEmuLG5C1qrrLaKvkW2Urus5N2mdTxoVnKw91s34=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3649

tipc_rcv() is used to receive messages from remote nodes, not from
the local node (which are instead handled by calling
tipc_sk_rcv()).

tipc_disc_rcv(), which is called by tipc_rcv(), rejects discovery
messages whose source address matches this node's address.

However, code inspection revealed that other message types with this
node's address as their source can still pass through tipc_rcv(),
potentially causing unexpected consequences. For example, a remote
NAME_DISTRIBUTOR message whose orignode matches the receiver's
address can reach tipc_named_rcv()->tipc_update_nametbl(). This
path can insert or withdraw bindings attributed to the local node.
In the case of a WITHDRAWAL message, it can call kfree_rcu() on
a publication that is still linked to a local socket through
binding_sock.

Reject invalid source addresses in tipc_rcv(), its unicast message
handler tipc_link_rcv(), and its broadcast message handler by:

- Discarding messages from genuine senders whose source address
  belongs to the local node before they reach the link layer. Genuine
  rerouted messages received through a unicast link, whose source
  address matches the local node's address, are exempt from this check.

- Discarding TUNNEL_PROTOCOL and MSG_BUNDLER messages from genuine
  senders, along with their inner messages, at the link layer if any
  inner message's source address belongs to the local node. This
  prevents the outer messages from changing l->rcv_nxt, l->rcv_unacked,
  or l->drop_point. The same exemption for genuine rerouted messages
  also applies.

- Discard reassembled messages of MSG_FRAGMENTER messages from
  genuine senders at the link layer if the source address of the
  reassembled message belongs to the local node. If a discarded
  reassembled message is received over a unicast link, reset the
  unicast link as well due to potential memory issues during message
  reassembly. The same exemption applies to genuine rerouted messages.

Note that all the above checks are applied to message fields set by
genuine senders, not to fields set by unprivileged senders crafting
messages that TIPC receivers cannot handle.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v3:
- add handling for TUNNEL_PROTOCOL, MSG_BUNDLER and MSG_FRAGMENTER
  messages.
- use explicit comparison 'msg_orignode(hdr) == tipc_own_addr(net)'
  instead of calling in_own_node().
v2: https://lore.kernel.org/netdev/20261224083237.165750-1-tung.quang.nguyen@est.tech/
v1: https://lore.kernel.org/netdev/20261222114233.402555-1-tung.quang.nguyen@est.tech/
 net/tipc/link.c | 98 +++++++++++++++++++++++++++++++++++++++++--------
 net/tipc/msg.c  | 31 ++++++++++++++++
 net/tipc/msg.h  |  1 +
 net/tipc/node.c | 12 ++++++
 4 files changed, 126 insertions(+), 16 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index ce6739d6cbba..44159b848334 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -1294,26 +1294,60 @@ static bool tipc_data_input(struct tipc_link *l, struct sk_buff *skb,
  */
 static int tipc_link_input(struct tipc_link *l, struct sk_buff *skb,
 			   struct sk_buff_head *inputq,
-			   struct sk_buff **reasm_skb)
+			   struct sk_buff **reasm_skb, bool *invalid_src)
 {
 	struct tipc_msg *hdr = buf_msg(skb);
-	struct sk_buff *iskb;
-	struct sk_buff_head tmpq;
+	struct sk_buff_head tmpq, innerq;
 	int usr = msg_user(hdr);
+	struct sk_buff *iskb;
 	int pos = 0;
 
 	if (usr == MSG_BUNDLER) {
 		skb_queue_head_init(&tmpq);
+		__skb_queue_head_init(&innerq);
 		l->stats.recv_bundles++;
 		l->stats.recv_bundled += msg_msgcnt(hdr);
-		while (tipc_msg_extract(skb, &iskb, &pos))
-			tipc_data_input(l, iskb, &tmpq);
-		tipc_skb_queue_splice_tail(&tmpq, inputq);
+		while (tipc_msg_extract(skb, &iskb, &pos)) {
+			if (unlikely(*invalid_src)) {
+				kfree_skb(iskb);
+				continue;
+			}
+
+			if (!tipc_msg_validate_src_addr(l->net, iskb)) {
+				/* Drop all inner iskb */
+				*invalid_src = true;
+				kfree_skb(iskb);
+				continue;
+			}
+			__skb_queue_tail(&innerq, iskb);
+		}
+
+		if (likely(!*invalid_src)) {
+			while ((iskb = __skb_dequeue(&innerq)))
+				tipc_data_input(l, iskb, &tmpq);
+
+			tipc_skb_queue_splice_tail(&tmpq, inputq);
+		} else {
+			__skb_queue_purge(&innerq);
+		}
+
 		return 0;
 	} else if (usr == MSG_FRAGMENTER) {
 		l->stats.recv_fragments++;
 		if (tipc_buf_append(reasm_skb, &skb)) {
 			l->stats.recv_fragmented++;
+			if (!tipc_msg_validate_src_addr(l->net, skb)) {
+				kfree_skb(skb);
+				if (link_is_bc_rcvlink(l))
+					return 0;
+
+				/* All fragments have valid source address but
+				 * the reassembled message does not have the
+				 * valid one. It could be due to memory
+				 * issue during reassembly, reset the link.
+				 */
+				return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);
+			}
 			tipc_data_input(l, skb, inputq);
 		} else if (!*reasm_skb && !link_is_bc_rcvlink(l)) {
 			pr_warn_ratelimited("Unable to build fragment list\n");
@@ -1336,9 +1370,10 @@ static int tipc_link_input(struct tipc_link *l, struct sk_buff *skb,
  * @l: tunnel link
  * @skb: TUNNEL_PROTOCOL message
  * @inputq: queue to put messages ready for delivery
+ * @invalid_src: source address of the skb is local node's address
  */
 static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
-			     struct sk_buff_head *inputq)
+			     struct sk_buff_head *inputq, bool *invalid_src)
 {
 	struct sk_buff **reasm_skb = &l->failover_reasm_skb;
 	struct sk_buff **reasm_tnlmsg = &l->reasm_tnlmsg;
@@ -1361,7 +1396,13 @@ static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
 					    skb_queue_len(fdefq));
 			return 0;
 		}
+
 		kfree_skb(skb);
+		if (!tipc_msg_validate_src_addr(l->net, iskb)) {
+			*invalid_src = true;
+			kfree_skb(iskb);
+			return 0;
+		}
 	} else {
 		/* Set fragment type for buf_append */
 		if (msg_fragm_no(hdr) == 1)
@@ -1378,6 +1419,19 @@ static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
 			pr_warn_ratelimited("Unable to reassemble tunnel msg\n");
 			return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);
 		}
+
+		if (!tipc_msg_validate_src_addr(l->net, skb)) {
+			kfree_skb(skb);
+			/* All fragments have valid source address but the
+			 * reassembled message does not have the valid one.
+			 * It could be due to memory issue during reassembly,
+			 * reset the link.
+			 */
+			if (!link_is_bc_rcvlink(l))
+				return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);
+			return rc;
+		}
+
 		iskb = skb;
 	}
 
@@ -1392,10 +1446,14 @@ static int tipc_link_tnl_rcv(struct tipc_link *l, struct sk_buff *skb,
 			continue;
 		}
 
-		l->drop_point++;
+		*invalid_src = false;
 		if (!tipc_data_input(l, iskb, inputq))
-			rc |= tipc_link_input(l, iskb, inputq, reasm_skb);
-		if (unlikely(rc))
+			rc |= tipc_link_input(l, iskb, inputq, reasm_skb,
+					      invalid_src);
+
+		if (!*invalid_src)
+			l->drop_point++;
+		if (unlikely(rc || *invalid_src))
 			break;
 	} while ((iskb = __tipc_skb_dequeue(fdefq, l->drop_point)));
 
@@ -1765,6 +1823,7 @@ int tipc_link_rcv(struct tipc_link *l, struct sk_buff *skb,
 	struct sk_buff_head *defq = &l->deferdq;
 	struct tipc_msg *hdr = buf_msg(skb);
 	u16 seqno, rcv_nxt, win_lim;
+	bool invalid_src;
 	int released = 0;
 	int rc = 0;
 
@@ -1806,16 +1865,23 @@ int tipc_link_rcv(struct tipc_link *l, struct sk_buff *skb,
 		}
 
 		/* Deliver packet */
-		l->rcv_nxt++;
 		l->stats.recv_pkts++;
+		invalid_src = false;
 
 		if (unlikely(msg_user(hdr) == TUNNEL_PROTOCOL))
-			rc |= tipc_link_tnl_rcv(l, skb, l->inputq);
+			rc |= tipc_link_tnl_rcv(l, skb, l->inputq,
+						&invalid_src);
 		else if (!tipc_data_input(l, skb, l->inputq))
-			rc |= tipc_link_input(l, skb, l->inputq, &l->reasm_buf);
-		if (unlikely(++l->rcv_unacked >= TIPC_MIN_LINK_WIN))
-			rc |= tipc_link_build_state_msg(l, xmitq);
-		if (unlikely(rc & ~TIPC_LINK_SND_STATE))
+			rc |= tipc_link_input(l, skb, l->inputq, &l->reasm_buf,
+					      &invalid_src);
+
+		if (likely(!invalid_src)) {
+			l->rcv_nxt++;
+
+			if (unlikely(++l->rcv_unacked >= TIPC_MIN_LINK_WIN))
+				rc |= tipc_link_build_state_msg(l, xmitq);
+		}
+		if (unlikely((rc & ~TIPC_LINK_SND_STATE) || invalid_src))
 			break;
 	} while ((skb = __tipc_skb_dequeue(defq, l->rcv_nxt)));
 
diff --git a/net/tipc/msg.c b/net/tipc/msg.c
index b0d52609b03d..d279763a85bc 100644
--- a/net/tipc/msg.c
+++ b/net/tipc/msg.c
@@ -866,3 +866,34 @@ void tipc_skb_reject(struct net *net, int err, struct sk_buff *skb,
 	if (tipc_msg_reverse(tipc_own_addr(net), &skb, err))
 		__skb_queue_tail(xmitq, skb);
 }
+
+/**
+ * tipc_msg_validate_src_addr - check if the source address of the skb is not
+ *                              local node' address (except the rerouted one)
+ * @net: the associated network namespace
+ * @skb: message to check
+ *
+ * Return:
+ * * true   - the source address is valid
+ * * false  - the source address is invalid
+ *
+ */
+bool tipc_msg_validate_src_addr(struct net *net, struct sk_buff *skb)
+{
+	struct tipc_msg *hdr = buf_msg(skb);
+	u32 self = tipc_own_addr(net);
+
+	if (unlikely(msg_orignode(hdr) == self)) {
+		/* A genuine rerouted message sent by tipc_msg_lookup_dest()
+		 * is a named message with data and it does not have error
+		 * bit set. It has rerouted bit set to 1.
+		 */
+		if (msg_isdata(hdr) && msg_named(hdr) && !msg_errcode(hdr) &&
+		    msg_reroute_cnt(hdr) == 1)
+			return true;
+
+		return false;
+	}
+
+	return true;
+}
diff --git a/net/tipc/msg.h b/net/tipc/msg.h
index c5eec16213d7..7de8024ac404 100644
--- a/net/tipc/msg.h
+++ b/net/tipc/msg.h
@@ -1180,6 +1180,7 @@ bool tipc_msg_pskb_copy(u32 dst, struct sk_buff_head *msg,
 bool __tipc_skb_queue_sorted(struct sk_buff_head *list, u16 seqno,
 			     struct sk_buff *skb);
 bool tipc_msg_skb_clone(struct sk_buff_head *msg, struct sk_buff_head *cpy);
+bool tipc_msg_validate_src_addr(struct net *net, struct sk_buff *skb);
 
 static inline u16 buf_seqno(struct sk_buff *skb)
 {
diff --git a/net/tipc/node.c b/net/tipc/node.c
index d066fd95c2a3..d4fe1ab82730 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -1890,6 +1890,12 @@ static void tipc_node_bc_rcv(struct net *net, struct sk_buff *skb, int bearer_id
 	u32 dnode = msg_destnode(hdr);
 	struct tipc_node *n;
 
+	/* Discard messages whose source address belongs to local node */
+	if (unlikely(msg_orignode(hdr) == tipc_own_addr(net))) {
+		kfree_skb(skb);
+		return;
+	}
+
 	__skb_queue_head_init(&xmitq);
 
 	/* If NACK for other node, let rcv link for that node peek into it */
@@ -2141,6 +2147,12 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
 			return tipc_node_bc_rcv(net, skb, bearer_id);
 	}
 
+	/* Discard messages whose source address belongs to local node
+	 * and they are not rerouted messages
+	 */
+	if (!tipc_msg_validate_src_addr(net, skb))
+		goto discard;
+
 	/* Discard unicast link messages destined for another node */
 	if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) != self)))
 		goto discard;
-- 
2.53.0

