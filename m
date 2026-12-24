Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798101167;
	b=U7yEmObjM7u3s5an/J4u9xLUAHCtmqdrktqZ+BCXXMEj0HCVLS4DpwG5NrN3etBv95kU
	 G9MkakDSRkCHkPYlOgRo2ZVURpoeJ7kUH6wMjGIUU0djGh9AanPhM4TgaPgthVxtfJWDI
	 FidIGbfei4inxUrOg4msU3gPr+d6ezqcP+ftMjpfmG9SlsoPasifiw0XyqXlFdwSgZJvc
	 LwBoXDB+sNx+W2PnsSSp0Xk1Qy4kyq20UoGSeNC1nzlgKBYy0oJ23FKhv+nXRJY5V386s
	 n/h+u+00UdKHxJUqf/VfQdxrQ+of+aEbl6rsBmM5S+rFMpa3Ppgbm2+gAw4lffFlsTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101167;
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
	bh=wAZebvEpincYg0b+yLF5227OngiNfcfiwXUR3yXvYEQ=;
	b=2CPDF5Pw6qzEuQ8XxfU02bP5qhsIujkTrcUnlNoDbXvQYYHrO+10Gxf8Jzt8grcmtbiN
	 +LgG2AegvB2QsxehHSO3c0x7Jfa1VrMCLSyh/6kybclDKM2RalfFHckKV4x4ITWbH4JAe
	 V5ZBqQg7Tl8ahS0OL8sGIIK6jdo0rfNYPCChfyCin5nM+JMEkXQFpfM4ahuGAUAM9uN3l
	 ckKOLgfAT4FDx08t3EburrbqWZcDAJ31Ez3Zzh+ti0Dn1Z3iqX+LssjD8KoCNSFLAKteC
	 WqQ3XjMOOt/STfFWgylmKGqDQt4jeroy0s2z7Oe1+vTSqEQ6NfmvQs+AYZcSll2V/Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=QcATNQnP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.21
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011021.outbound.protection.outlook.com [52.101.65.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAB6606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAB6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=QcATNQnP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CvvBdVxiMxRI0V3js4980GdhH+ugsUsTFVe7lOFdgULdhUOj6L7WNajj9++nrTaS5v7mytirMfeoYW7jNVrC0Dc/9DdAN94yGs5LLEoKsrL4qUW43CvZuAjD3zx9apbnn+x0AmJiKRobcil9ZGhfaDlf1e8Q7cRHOp0jO9/aLtASG58p8RwQoWOss63rEqVvUq3uAqgGrGJYhXryID8X8QZIUTPYvesDOncrSQYFbXDK7JjEeS42BILrBIuFJvFumv+i7f8oUlvaGaU+kma7xseLKbcP2dKWXc3fd5XlGwK5kU/eakC1y2fibWcYsh77RMI+0ZTTbzNcxsN9mtDi2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wAZebvEpincYg0b+yLF5227OngiNfcfiwXUR3yXvYEQ=;
 b=daGwqrVaRUt6i/lScCiuWiZRAqHS5RGOAKY882kxLL5O4Jn2FU23JOJjIsfFFNFKjBuTnKKWFJyhWm/pFry2ktFPntbnoe/YyfAUKpANiHkiv218jyVXRXjjmzVZ1q29aQZK1EhK7FwGt7Qh323yFatd0fouLyPOJEqoeoCLfVI4oB3hbya/Z0poraN0LtoXqAe9ETGIMpSSGIJ+1CWFOVNZ3Q3dmY7iQhc2ZEMwbP+78loxo8QKsPa1dylmZLW7m8SMm4RX/aTfXTU+E8mlbypbG+QPIuu641uDjzjuLsUnPPpZrCzmkWiuIprMdQ5kgXEEu2EpFzxCFird3zvzBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wAZebvEpincYg0b+yLF5227OngiNfcfiwXUR3yXvYEQ=;
 b=QcATNQnPqMw3k1nDUR9zhwlTFn5KeAlsNZ4L+grrWcZfla92AoqDU4kZTczNDVfO587Wxi6xhl0RViqQabidZxUGVdcJ3RDIBNmHyeMccND2ZDO6BKOQVEBX61a4Nebu3ft1GjfQHH1joxLNHiNH93H415uc9oPjA7i4nCqrzGBq85dLTxtEWoH2xLpUIrOjv1amtq0tHhd0WEqrJgZ3xAFFYkeTQ5yzm112RF0TbXxdptBTIA1aegI7bW8irnBmYKCkSGuIAj5EUEXD7Th3gTp7sYP9nk0u2udbMkWazWAinmst8GcRlQ0aRT3eQFOGfuhtLQsQU/5bsu/H3vAzyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DU4P189MB3499.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 08:32:44 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 08:32:43 +0000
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
Subject: [PATCH net v2] tipc: reject message whose source address is local node's address in tipc_rcv()
Date: Thu, 24 Dec 2026 15:31:38 +0700
Message-ID: <20261224083237.165750-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0008.apcprd06.prod.outlook.com
 (2603:1096:4:186::23) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|DU4P189MB3499:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cc65acf-e6f3-484f-83bd-ef6094eac50c
request-id: fb3d15c3-bd70-4c8c-f335-08df61987b17
X-MS-Office365-Filtering-Correlation-Id: fb3d15c3-bd70-4c8c-f335-08df61987b17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|10070799003|376014|366016|23010399003|11063799006|261021121427099003|261009223027099003|261021135927099003|3023799007|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YFHKj5yqPNh/QyPaLuKuXIf/t7iQ8bpTIaTTYwWocYsl3jPOOut0ylE+utY3O2+86z3H0YI4S/aiU0ojkP+94Ow0rgb+3lpx046KDE30Ib/h3XAfJJoVVXEEU6piaXgMJKLGDG0VmsaDCUBCKqCaDSOlW/M4cZOr1US9HdRdSWaFcpZAZl5GlWSeef72hX8ToDKv9eR2vEZzcjdSYhs1UrV3HXsP+UD8kIRz4fJyz8deRTg3pmpx5nqmRp51RtbPblDLbTsBhyqbb3cXsScPTC6mfBE6QMDPurdz193kJbkqMjB0Ub4j+40LGnQbwPjrNa5QB702GuPMp4t/NHhOyzOZwDnERf4ksHrhPXHdKiWzAzi/+LwQ75RZ+DGpi4S8eAO7N5dLjVwVeRO66DUzUStzY+jgdMhPOx0C/+nLugnoHBT+bVczjRA1prYWgKnbjxojZiir8s70UYQnJgAyPzKh+kBg2Fkbjne4kZtHGOEjOeYMHxsBQCI2Cd7J8Kt/UjAj2zU9dXmSnNSbN3moBVXDZ277P+/8lE/8CKa0ZWZAblHr/FC/tB19fGiFWuaR0uxwYtK3iAlxwWGRmhAzxjyg/lyjrYAMhhUKRbV31HuSkMb9ZYMvbdMkYrYSe2Ou
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(10070799003)(376014)(366016)(23010399003)(11063799006)(261021121427099003)(261009223027099003)(261021135927099003)(3023799007)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bmQ3dww2x8Hcne+rHKB0UHZI+1vHXEg8BVMAiVAA31WwrZ4Phl/Xlyt6WOM1?=
 =?us-ascii?Q?YLZQ4e2CeQSzrdNqr7kpybsDRUsLtfZTC2AQ9gqXyNHArfEkUSHdF8lzOTP/?=
 =?us-ascii?Q?jMK+Hfx/oe/a2c51D6grDszsUYMhgvrr4Ktf1fKqPgrnOlqyhlQiIa+Vayhh?=
 =?us-ascii?Q?XwI48vouL2nzYGewbRv0vLUyTEK5TJWdO6Q9i5kNCAAd54clWYaB0QID5w0o?=
 =?us-ascii?Q?mkpBRV6DwSjoalOdPgVP8rK9p7T2vKZH7OcPOu0CDX24co4jVX2y8Uet4sW3?=
 =?us-ascii?Q?nBMRleoK54zYGh/PcRfqNi4mlDMXDJXQ55VY7s7MHTRNZrcc0LvTeW9YmFGP?=
 =?us-ascii?Q?bElcVZjyD2D1F4/9Crk7f0Y96jsWCUMLHMugz3hCIiN5iZZjWWJmGOwIzgOC?=
 =?us-ascii?Q?TuGn2RERHleTV+ezs+It+cAr3jdpfEf2MqXxfSSNZuAWwiPL4A4J6adrooC5?=
 =?us-ascii?Q?NabYYowMWXySm5dJry6tBp+/0G2iMwo35QvYniKJOCzb2e1i/GccAnwUQc6b?=
 =?us-ascii?Q?ASpQcsjiFF0EXwj7XVPzswXWQoua+yDH/os9IO//yvsg3bGQHQb46AZfFwRs?=
 =?us-ascii?Q?+e0ZUrdEy4/2+wxzlvVmxVVx/gJK8kdBa07YuZlVsonsQqHIIddhEXw7NJ4b?=
 =?us-ascii?Q?esnLAnyEkXkuR0MsK+EHJqUPVhBBseNwAXjcaROcnV5DDoa5jQMCeMcyDgOY?=
 =?us-ascii?Q?Y/uWUuBexPaIOt/agsiqx3aI2lAw3b9IrASqiOynqSEttTdWzZYe3W3rNFJc?=
 =?us-ascii?Q?P55/KZM2rIAxXlgm6t0PkW0Qk5DAThoygAkF0HxqjudgHKfT1P6MhbChE/pu?=
 =?us-ascii?Q?Mp+KmpMA4jb/PUQF5jUK7A+XjoqPrTSFCvud/LnJLGEp6pq+Pb0zxoGQu/KG?=
 =?us-ascii?Q?Oo0+k9t0bNYIZCU32NglmcG1YCVQUxcDNBCAh9r4hKcWZPcBPS2MV3SzLZhs?=
 =?us-ascii?Q?kTd/lyANQkmTCEbbFh53k6SVMTJ2ix7NW8IrulX4oDZtoqiCPg307W/VQUpx?=
 =?us-ascii?Q?IPIb1AoyEfsbZbMsG8bMOjWt1frqyMzqVwPR5vu5r531QImB+Dcv+01+a5eT?=
 =?us-ascii?Q?2QZKTi8fKI5hBBtd5/OvPr4gB+hkhwAV38IO4deznxHnuFqaAmeZ6mgE5ydB?=
 =?us-ascii?Q?IelmGfgUrTVfus3Ai0Yz8enFZtStRw9chg5tEQk3/9wMI2OibAKE4RTyzgXL?=
 =?us-ascii?Q?ZbnimdlYcM0/WJfztWr4ysf02qz0B1I1aOD8sHl2rUDugZza7MchEup4aY+P?=
 =?us-ascii?Q?69ZOzstBP70UyjcbrlFIQr4ItM91Wf4C7GA7O/bZ0a3/ae9XecsVN/RtWnCU?=
 =?us-ascii?Q?FDfia3BwKeVLoAGYPDD7cauYCOAIpvDy6RKDTd7vpVItGgsifLve4Pqu47uY?=
 =?us-ascii?Q?bS+n5jrozVJukLLmXffkLn8apxvAw4KrUfs5hinX5qcjm6qaPV3CHGiRzs8f?=
 =?us-ascii?Q?A0DTUMv9XB8tkWf1HoT0GMyHZV1otE5z+ZDBQ3DJ4g6XJ2ETXpdmjQhhVWwK?=
 =?us-ascii?Q?b2zrKNkWz5+jiW0t3vVQTDixvIU656dnAMYtsUbbfAnCoVY7BaOHQ+Dww/Du?=
 =?us-ascii?Q?pbIKS0C/o+1tp2EW4RGWyexP4ORciJRMzqC/Je+ZUKwU2HwuB3fn34UvtOWV?=
 =?us-ascii?Q?coxuOE0Dro+iQNDlkuXWwSPNvqGy/3TuDMoUwT5xNo6j7JMg2FTfKLvz2A2O?=
 =?us-ascii?Q?8wFPgZXK7RWaBFXKxM1tDA88U8naooBOCMMLGhNSsRuicxQ2OV0PVfuodvNA?=
 =?us-ascii?Q?b8sksxRYNWoYTgEKL89Gt7Ir8LASIr16nTslT6Ia3ADGcHp5NounRuvMqzdA?=
X-MS-Exchange-AntiSpam-MessageData-1: 0nd/ZsHJ/KIiEYtNgbDgiE0u3XZFptfO51Q=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: fb3d15c3-bd70-4c8c-f335-08df61987b17
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:32:43.8884
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ePjisWzlBu0+eHYsZPnjUbeWdHnOnN4/BTzHx2q+HEe2CCwxof4SUvKYm/vyNDjXejomz9IqhF6GHVDv4Zr6eNtf/5ZvGL66ooVuxjp7CMg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB3499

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

Reject invalid source addresses in tipc_rcv() and its broadcast
message handler, tipc_node_bc_rcv(), by discarding messages whose
source address belongs to the local node or is zero before they reach
the link layer.

To keep this patch simple, verification of the source addresses of
inner messages in protocol messages, such as TUNNEL_PROTOCOL,
MSG_BUNDLER, and MSG_FRAGMENTER at the link layer will be addressed
in separate patches.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v2:
- add actual impact of the issue and scope of the fix to the changelog.
- add code to exempt rerouted messages received via unicast link.
v1: https://lore.kernel.org/netdev/20261222114233.402555-1-tung.quang.nguyen@est.tech/

 net/tipc/node.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index d066fd95c2a3..7ab29d211e4f 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -1890,6 +1890,14 @@ static void tipc_node_bc_rcv(struct net *net, struct sk_buff *skb, int bearer_id
 	u32 dnode = msg_destnode(hdr);
 	struct tipc_node *n;
 
+	/* Discard messages whose source address belongs to local node
+	 * or is zero
+	 */
+	if (unlikely(in_own_node(net, msg_orignode(hdr)))) {
+		kfree_skb(skb);
+		return;
+	}
+
 	__skb_queue_head_init(&xmitq);
 
 	/* If NACK for other node, let rcv link for that node peek into it */
@@ -2141,6 +2149,18 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
 			return tipc_node_bc_rcv(net, skb, bearer_id);
 	}
 
+	/* Discard messages whose source address belongs to local node
+	 * or is zero, and they are not rerouted messages
+	 */
+	if (unlikely(in_own_node(net, msg_orignode(hdr)))) {
+		if (msg_isdata(hdr) && msg_named(hdr) &&
+		    !msg_errcode(hdr) && msg_reroute_cnt(hdr))
+			goto dest_check;
+
+		goto discard;
+	}
+
+dest_check:
 	/* Discard unicast link messages destined for another node */
 	if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) != self)))
 		goto discard;
-- 
2.53.0

