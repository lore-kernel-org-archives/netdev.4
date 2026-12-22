Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939765;
	b=LLlIiSuL+8blBue4e8lr59f8uRlGwq+wUwmknV4WEx+L9QYtNb1hDR2fE1PR+ag0vgXp
	 fxWXQjlRtoh5363UvW1amFncDpsJT8tpSsK1xOdbT+vFeDTdpARL8WlUlSFFO4mjZeFnQ
	 AOxikZz7XBDN+5T4SPbna/wWy38nRS7Un4Mo3jIdlHUhlhA6GR5uUIsL+luRV6jc/uEyh
	 M0hiuIHCOY5L7bC30SRhWCSGnVlIEa+641/Fa+mxMAzChbQKcx3Ue3hX1VLjzd4pYSgcX
	 uOwoFFvMtf3gFQlvRxP1W1YuoVen7N8PKOaAetTqXHp9vUO4s+KK1i0qmx4QK02vdbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939765;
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
	bh=7ref/wRQctR8ggRTTt3jsSaFmC3hl9LNnehqJvn5bE4=;
	b=nfeA2mEKwVCz2/EvcZSnIUmYl+SAF0tSvP2Zk4EtY7/1iEUKgCqzQi9bxt/XKjF2dLlj
	 yFNzU6Qjxw0DMNhYgv2xWMp+GkvUnU9L5aFjJyann0ER/Xm4TbgESyJcRXKbXTFI1v7yL
	 pWajSBVL4Zz7g7X66ZhafrM1IJMrQtrBvZRn0bGZWw5t4d8YVbcLoMPvgosk6n8WjlkTi
	 YNfCEyzghRM+A0iJ2XTh1JPANanB66FJAa6PiCPG0a8WW5mOVZUrCCj4l3HkG9BHCNpvT
	 Vd8qKeswfNQLQDPL22cCoF3so+abZlvuwh9VJCxN2cumTMyvFXvNZD4NaSnH34TZcag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=ytfBIfaf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.62
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011062.outbound.protection.outlook.com [52.101.65.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BF8606A69D
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 11:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BF8606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=ytfBIfaf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xNFsZ1q/IKkQNKx5aMELC1kDzOf59tV2FqIeFtUIa8j1LYjFNAWZaHEGrv2PU21qXxXf1X8rp2qhwiSX0qjptJG8WaOqJgtgGTyaNyKIOMtN0I66WQVwX3tDaP5QDX6YiGWeKcK06kU4/L5RsBtNTStSTs7K8ICSPa057399S2WZbHKYJBtKfCrT7HAf535Fzv6dFKWbFxFvdhe6T1jK4Yn4hl3Pq7WxPI2q6NxibGC7oZXJO4z93Dhj4GRAkVmzAnVPxPfo67zH7CpFqja2QcwAE0ZihsjZntJLkB4x4YzVuXFxVW2/TkXWYH6Jz97f6xmtA8VKqiI6ddz+2Mrz7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ref/wRQctR8ggRTTt3jsSaFmC3hl9LNnehqJvn5bE4=;
 b=W1pA1pe5c2t0QoFv9w0uo2ZdQk5Yos/NpWOoIwbOpkQlMXGOadk6sWPGhdSxtMIfBSFyF1oBGibKUTWTSruGf3Asu7SBHD0bv5D5w5VZeq9MpOMDcOgMY9AYtCxEYQcBCl909bznIN1+vDEjG96CRLgqpFuhbjnxbC2GsF351YmpuKCVe9CnKz0fw0bAFSlC/gu5zk3pVx4SHGhzZ5kdEHBGv/soPk5ivVrz4OTfbtReTvHQ5IZpRYuFLNaJRucg/xPX63QZwsjrqzc7iWe4qi2x6wLnFRZDpO9w+lsWHlpQG1trNnJfM1+moCVw1RysFPsdBKGivuoWLFvyTFk0lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7ref/wRQctR8ggRTTt3jsSaFmC3hl9LNnehqJvn5bE4=;
 b=ytfBIfaf9zYIKuNzqdl8JhEiSk97+y3Zi+WjTCdTSBMa1SZiDt985lGRrFRiHda8njhkAPn19xNJbfiPsyFrozRon5akVvtJLFeDMJ37OHsaAm5syWSARimjziEsUzr3uM7maZEXzpt4q9q7CB3X96oNSntChfjuumJpOwBKJcdIFlX1KKAEiDHHiA6E+ovcrVL13zGSu5QyoB25FyOKxYHQrvHxN8lXiZl+aO1vvBTtQXoxv7WXEC5XZwPX/JxPXa1kVK6+Z2eVLS64xA5sdvbCwYxnGFK0kMrb0Y22jfmChwbQ+rogyoS3tRBEoPPk7wZ4/uypJMK8HFPGFVS/XQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 GV1P189MB2747.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 22 Dec 2026
 11:42:39 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:42:39 +0000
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
Subject: [PATCH net] tipc: reject message whose source address is local node's address in tipc_rcv()
Date: Tue, 22 Dec 2026 18:42:07 +0700
Message-ID: <20261222114233.402555-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0129.apcprd02.prod.outlook.com
 (2603:1096:4:188::19) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|GV1P189MB2747:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50fadf3a-25d8-446c-9cfc-c39d627b764e
request-id: fdc958b8-5061-4296-0c52-08df6020ae89
X-MS-Office365-Filtering-Correlation-Id: fdc958b8-5061-4296-0c52-08df6020ae89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|10070799003|23010399003|11063799006|56012099006|18002099003|3023799007|10067099003|261021135927099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	0SxMuTRaoZRiosZZ2/LMcYRi75vkxYJ9taNlnjBwg0pQw1XGEi8KVNUc3g+UHcgp+IpZvEXqkDm4LMZnC814fBZzCM+UnfD7vx7bWVwimcCKuk6i1SMXzsJIgKov112w7T0CQ2Nk88b0H7uZmIvYimgRaxqJsusOwxBITJacJOTBLx6ca7TGWHJms1cUelQSxNUhHgyoQMey90PHAJGD3ihchAF470QL6vmaMZIQz1VylchkqOSnpnCzbLbWNazo4kWYO3TzqcN2Zic7KUdb/Qk3+cx2CfW/TbZvm3O74zdHvz8Ju/f0SekquBdCemoPlnEosI3GauSzb/giU+QOiQCY0des+6YCUBo3Esx98OjqP8ygZx2wiKZbTcmf8N3i3qr0/5MLNJl4B1Pkm0qTPzaYyKpLGLhe36Esginz8/+VytFjVIA298meAEYSDuxdL1yuvxpS2dDp/yN9Lcwtwc+ufpOYohu7jZK7MW9X8APuhWMHYN7tAQxHocQgwSYnaqndEqAWhpqqjGnhVFq6H/QdniNp+cNAn+GbywLlWZZGmo1ions7jEdmMCeKaVX0FWBUkqoSOePJvUfFDXeOTWAtjQ0UW2B71TU5TspB0v587OlFL2TWeKFE1WW5OynG43b11yeFbOtYxGvvMYB2c5g9LJuJyBQgushShw6S8Ew=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(10070799003)(23010399003)(11063799006)(56012099006)(18002099003)(3023799007)(10067099003)(261021135927099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xZhCGn8S3XQebzFzus4XIjtLoXwU1jAemx8qMbBDbDzjck7thsN/zuVKVugD?=
 =?us-ascii?Q?CBmiOHuTSZeVAC1YSR6vbrh80ah6oL2e1Ew5YfAPs9YYprjK7W5jmc5dOaWu?=
 =?us-ascii?Q?cW/5hAB0T8IZVVdcWt8dVhs1r79z6FtInzTctK5W31zkk2mNGXBUGlrT3s9V?=
 =?us-ascii?Q?6sc7CDTnu0y4q4N5Do0uv2leSyfPDaJQ7SSDLg0NnPUioxi/zHQ/zHThnAEu?=
 =?us-ascii?Q?uKa3ZOoZpWCqLGT35EOwLZ31SwTTPP3bpDo7ePoOKjqOn6Vpbujh5MaOjC6z?=
 =?us-ascii?Q?GOn29KKhXpZk/lNhfR3WkfB4Q6v33T4OztL8CGniq4cxa8gjri5WatZI5Q0x?=
 =?us-ascii?Q?pnheSsrA6to66OjRT7CbFU/iQz355GSAxuDd9FJqg5wDJ7Sve/B8vZuzV3Hw?=
 =?us-ascii?Q?hvoU2+lF4Xiaf+/aI4DsoW3134Rymk9HK29zFIKeV6KeaOabDhe4hTa94ZS/?=
 =?us-ascii?Q?JH5nsDQoSnY2LdXl1q8sRN0kbMBvB8rERWbmongcS08EG00oVKL+dkivVtOx?=
 =?us-ascii?Q?7rKklj3vJ/8VcC9s7PXASfXXxsFseJJ6ONPvONi56K9Olx9dtv+gmuksjB3E?=
 =?us-ascii?Q?emLdlSbh4B6uDcxQ5xru0ZS3CVFnBymNy47KdKB7B/hMP2cu7WK3YWy5joGP?=
 =?us-ascii?Q?hF2vV7gPgpT/YIyg+N7FxyQSfL+fKNCeZqbWUG+6bFmPKR+PlegaQuhLwsmB?=
 =?us-ascii?Q?LC10xlTB7AE+9HC+b/9YFf5gpc2qdfTZy79Ltc1dvPce2WakHpizQFaz+fej?=
 =?us-ascii?Q?ihh3YzgjFjWgoG/Sme9Lfr8a6JlRmsXbbdgvECzbtJCSCuYacxZElfSJByox?=
 =?us-ascii?Q?0SB8WD3seMjB+5g+iJlk0zBKoeDqdMbfBjCGNGGknGtwC5dbFzFvMjG0M+YC?=
 =?us-ascii?Q?+a8P3PTMBqVIFSwLU/F8vFOD+qKaoO+rpojkPATI+SrTvwFbNk5bDEK8vRvW?=
 =?us-ascii?Q?2JLqE2TXBGITo6WHOHPGjs3XdTo8fPLNOD8KnQ9sw87zmgQkzpA/ql3MjDDv?=
 =?us-ascii?Q?QMCpoipxo/3rLC1U3Vb20b5fwbdkM9PssWejbq4eptjyD92GTCTIJ2BsOSOx?=
 =?us-ascii?Q?X7GpO/dty7dhJQs29upy98qCx8Z7cX/UnCdcXnlSXoKCdsYHgs/ILmdIJ3KI?=
 =?us-ascii?Q?hhaPZaF4DcprmZF2T3khYTKZ6xke9HL0M7RTfTwPpIYQ+UTRd/+8mBzLjHsm?=
 =?us-ascii?Q?oSOdU7PiTWLbqLuqZdW43xWDOy8CnJ14SdTKSllY4IBJ/m5obDnCrIY01AeI?=
 =?us-ascii?Q?Qai+uXsWHfdIPu8k6ymGqxvJrF1t+o6lCMs3xjLm3PPBkaVpyMe1CJPs6BEx?=
 =?us-ascii?Q?XXoA9CoObXzoM5CEY/NLRQ6QKjv9X020/IpsCc079VWoe+XiH4wpco4aFooH?=
 =?us-ascii?Q?7/WuIw7KLggXXAXspSAgsuryjBiqgpbMtqejyRm/5KdhIv6DESs/VRmDe+mh?=
 =?us-ascii?Q?8Mmcuozf4wa8u2eozPukpAdxoZmUPAcWYsGQD6o/2nuH1afIbLIUZTsRuUQo?=
 =?us-ascii?Q?W8PVQLEk87C4pV3xnv/gibSVy1RokTO/jrSzEz4b082dZULo6Xk5QOn0YeHg?=
 =?us-ascii?Q?eG2yWSqg3ZHspOVmu/95bSiMV7BDKBmzvdDkhCOrIg8TxzzJ771eZB+B7x/d?=
 =?us-ascii?Q?TVpeq+FXVbPkNCBAxLP0oMsI2GVh7jCNOX/u3SgAKEek/WUkDqDREOYDQ62M?=
 =?us-ascii?Q?FDByc94KjMsJgQ9eAKtm8nxmIgr5vOcHHDFXmeVZ2ql4AsUjNjzhy62C87MS?=
 =?us-ascii?Q?7giixlwd6GTWaoJOfUfcsH2mj3bV30JVHjZBaUkx9xFogy8RvMIAiFkJKLVW?=
X-MS-Exchange-AntiSpam-MessageData-1: BKIk1qHGq6PsifMKtOakkSfQWc2Oi8X6jro=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: fdc958b8-5061-4296-0c52-08df6020ae89
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:42:39.4582
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fvnlqRTVkMTEBXQsntb9dzSvJKqHq9+1mkybLk6HaPPISN+xB7SBl8ML4QOCe4O96I5QummW087CkYT3tQemUiSqK0gobxsIeaFoJt2lFNU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB2747

tipc_rcv() is used to receive messages sent from remote nodes, not from
the local node (which is instead handled by calling tipc_sk_rcv()).

tipc_disc_rcv(), which is called by tipc_rcv(), rejects discovery
messages whose source uses this node's address. However, code
inspection revealed that other message types that use this node's
address as source can still pass through tipc_rcv(), which is an
unexpected design.

Reject invalid source addresses in tipc_rcv() and its broadcast message
handler tipc_node_bc_rcv(), by discarding messages whose source address
belongs to the local node (or is zero) before any further processing.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/node.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/tipc/node.c b/net/tipc/node.c
index d84b0274fefc..8317f2698499 100644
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
@@ -2141,6 +2149,12 @@ void tipc_rcv(struct net *net, struct sk_buff *skb, struct tipc_bearer *b)
 			return tipc_node_bc_rcv(net, skb, bearer_id);
 	}
 
+	/* Discard messages whose source address belongs to local node
+	 * or is zero
+	 */
+	if (unlikely(in_own_node(net, msg_orignode(hdr))))
+		goto discard;
+
 	/* Discard unicast link messages destined for another node */
 	if (unlikely(!msg_short(hdr) && (msg_destnode(hdr) != self)))
 		goto discard;
-- 
2.53.0

