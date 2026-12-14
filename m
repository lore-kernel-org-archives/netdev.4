Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211353;
	b=epJIbwPE5e46fgqq/AS2eZoCg4stSHvpWKdfBbPOR/3nnKVDpK8Qzb0CjVJpM42FviWz
	 G+65QZmHWfSh4TSY4fo6qZgk/6O66S6hW4lgxJy9cU6y9H1w5g4jAUMdbXx/7ITOBcB3R
	 C+EMIYaoRdreqLVopFV0yWWbiUzYOkhd5FkOH2GaqJjH6AbWK/tsxtgyRwMYMVlH1X731
	 GEemsXIkQkEpTE9u2P9J41xfF55g/HB3/dkGL7erCE04z0HkT6U+WztTHXA9YDZcI8QQX
	 AuJf/WMTQjXwiyoMvZcX2L3sl5mLYwOmZC/yIPaIcnzV7ZNbBzC9MrpjsxFoqE7MwwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211353;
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
	bh=KIQiGPv9bqdNwRYvvz0UMfh6ngLkq8LkvofjOcNcVEY=;
	b=1YZgaSUIrP1xWP15uh4j4L36KNBI4jOWGktQBWOdYW+ZJKknwvBh8IqUEQFKdg68BeHL
	 Mwa6Ud7mTU1LHuu+/hRrZTywlOipekpr8mXRbi8K7TNV8SYc57vxqQZ1bVcAg1uiwb6DX
	 1++tyU9Pt8/7gGJzfDCQWYYLCL13nsJ6F68mMAU/ISJqDQTAmg54qpGf7G1V3Wi7PTBJ7
	 LLFEfE7TGIWUipxDen7mLP2/N8Bvk9dQgabnBdoDtiBZR6RhwZ5kj9tRM8WINmVgqHbkb
	 G3UvPSteTASC+Q6eSu6V8+ubNjPijjXU4Qx+YIYed8OMdwnEavnihJ7CYdvVVgUrK1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=pIhtg2Li;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.13
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010013.outbound.protection.outlook.com [52.101.84.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DA8606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 01:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=pIhtg2Li
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xmCXo/fmtPwAtNBKkH2/bcw5kCpr61RIsUFTcOwpymYVMnPFn2FEU3cEcsADKaZHR7w/ai7vYAkt9dDGL7y7cyTVBNj/FNNW+JMcv4RiU3BBzvdi0GCapcjeLQreFUvYaQBBX6jz/G6JPmSA4lL+s0isQu43B8Rq2SBHnjtY6gXmU/9Fg7Ex+n2tgpn9tOZbG9tc/Qn0vc4zisl4JCJipIp1iNyboe3q/urNWKPXrGBHkPqVZgpGqPt52dIYAcW+gDAvPagX/Rjh4z4J/ILJRH+seE/wXrPB3XHLVfDvS92fUhzzy/y+H9hF7dd21LJ49kQa55sD2IEC2goDRkbFFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KIQiGPv9bqdNwRYvvz0UMfh6ngLkq8LkvofjOcNcVEY=;
 b=DmlyjPT4p8CPf/pg4ZIzU5I4b3vavDYV/b7EU+MoQT/kTGcZ/P3s/yWOWLq83ZQJBFzWo79uqmChPEka07mb+IUNf+Ul3YsWGxDPEGWsdWItfJ3L6IE6dklPtFnh56IkiOUrODEYBYZo2eTnqnapHdgnqefbtsC8mWBnJcT2DhSKK/A9xpGElktNv2fRBk9QFuV3Ry8RlTuL952hQKVB969F+WwWliP16mRS0bIGqxtddCGyx8/6eWqd2H3htFKlV3eRIIdieGyUTezkgOCRN3hhYE9HxfNAaFEuyJJo4NPxJaPAUTJjzzqgD6O+voXShbof/tdWskrJe1TPmppT8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KIQiGPv9bqdNwRYvvz0UMfh6ngLkq8LkvofjOcNcVEY=;
 b=pIhtg2LiF/2ZK+qas44rTvOBh8Pp4SX2d7mZrCsBeCG0OrWgrKmG1s8VFxCSordUJExvwU5i3swdc+gS9kX07pLoTD+aPVfWWhBI8eZPRAAw5l+XWV483Zzkm0hxP4h+Zf/vtgAyGHA1WPB+nrgMG5ubwiaZ8BH6kcm6UK9jrwG3jH3GCBqa3YPizQ8BScOV1ZT/baSjyIlQ9+S62zOz8X5+p+djmwTQX4WCsgfpRaz7bnUGVbDXf6pjd2oV+ZzUNDcS1yVp9ie49nJ5L991zwG22mh77KYerqtgoVgCK29TWMNF9WTn1jUYbfBIlVfhd+1I5IGl/LAqG5pL1jUOlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DU0P189MB3182.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 01:22:30 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 01:22:29 +0000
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
Subject: [PATCH net-next] tipc: remove dangling link in cluster_scope list in tipc_service_delete()
Date: Mon, 14 Dec 2026 08:21:52 +0700
Message-ID: <20261214012221.44583-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|DU0P189MB3182:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34681d7f-9b4c-48f5-9a20-6cea637909b9
request-id: af16742b-3c0c-4bf5-f54c-08df5980b811
X-MS-Office365-Filtering-Correlation-Id: af16742b-3c0c-4bf5-f54c-08df5980b811
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10070799003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	q+cCqLQtZRdYoqU4kYdRyPjioev0hu1PMLZEqFQKWcStcxGiWiMWd2GbfdWs0ZJei4F90BAViledKfZ8F9iJXT1Mm9bXKAiiV6hChQuvITB9OOnXklhbYpe7lCWTX2I2bT1XdczFi70GYTRu5hHf3U/0ueza/jAWM6auIgDIdYAtujP03IHqimFRhBPpVQxWpmor2lLOVzglvnbOc2EchgkZZfZJOuC35QwxKBbNDNgjZj1bfqsvMfzUe1DxjPwoKeqhZjhwQ2EQmfBsHi/OJFXlwFN2/WVVHn/MOi2paQ9kjTDHsEOqTlg5R6odXheHRpjMZB/RMXxX4pFtp5tmHW+8CJWBZqIFbXrg1nFyPbxsz486j5zpmdlx9fyt5+wuogNzrDXe+hTCy779+khrq25q84XeLDyDaRtwXysCgW/wRsD6g3mywiRV5gR8CY80l46+GRDl47Ftm7bJDM+CgvBrE6qyIRXYAhU16vrH9YSkHZPbZ/aOzS+o3oOXb8MqUopHgFkXU+H3NO0cIXCyRG1xWwGbLGOdyrr33ADVY0ZYVGVaiSITKHehsnLA+I5Uq8emlO0xRZYWX/czAikaWe2FwLSnSlc5eL2H+ylFf1KMbW4hU/Rjh/6Pb2Xk/KcV1Yla6eRSDGBuTmYoZFWeroZVVTmFtkiWBhe0NkCrSIE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10070799003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vhcPjpRgW5XrTU4Qf5M6bb7Rn0806+UR2vBZsqUCzA5goWGuemTgoC05VMFu?=
 =?us-ascii?Q?pybInDBVDISXGnoVX/x+Vskm5tDu6kD2Qe4vwIXOS6pAMLuIcwb1h2vIdxok?=
 =?us-ascii?Q?aSRMbRjYzeJjPGOEw4IIgPjniTctXzyqalbeRcEnW0NGWYH7OcTJu5dMZKb7?=
 =?us-ascii?Q?iOvnh9iBAZRnn/IF5B8ebzef8BeJdoW0UpgXyG5xDoQaYT79DP1o6VARm2V5?=
 =?us-ascii?Q?29sJdfpW+bgD9utMCEb+bNP1QbIyv+5mrExSx8RieGCEE6tTrsJBpfsnsK88?=
 =?us-ascii?Q?iGcfvIav1SLADHzFc+wdPONehv8m6sb0yvjnkWwWa5xzJYCOJMtL+SfjJOh7?=
 =?us-ascii?Q?zJJmnqQgOXbOcNoYAvRVi/eG1VlyN8ytSxEgLBC/s2HToCaXC7nK/WMX0hCp?=
 =?us-ascii?Q?1NyV1LdgMxoPvNncPv+IaLuunrExTJUSHGEQBCygww3WWkeWJeWbssFCrh8U?=
 =?us-ascii?Q?2uGHEj/OHD6io/LoEikMTMsxjv3Py87EsBK1stm94voBZFBMl/srpUF8IP1N?=
 =?us-ascii?Q?xm9uR6IQqjoAP2Dhk90DwqXb2ZhP2/irgjSsTajfq6x94VI93YSrtyRHNVCo?=
 =?us-ascii?Q?yovUfmkr+CdsJsnOc9ErnXQzC4j/NgDttQTWvemXqPEh9JQieqvUaKogP6cE?=
 =?us-ascii?Q?Ga9VAQ8lAUvzSZTd1qUPlcsqQYisXKfJvxKsCaL4Q2O5wKgUMoHooNenMgOz?=
 =?us-ascii?Q?JeHpWd3sZzO11Kjqc6+3g6CNU0GNAwyr4lQs61nQvTpOjTZ/joGAHvaMBkvc?=
 =?us-ascii?Q?/w8brfA/DMi2AmNUJdOjToxgFlPTXS9oWsZlSvBzu9xYZQ1enME1FNnOZzBJ?=
 =?us-ascii?Q?K49woZ/ARZRoowSu3fXXubcWKdJpglQww/Vd+/do+TpDTACfES6QXvWTbVm5?=
 =?us-ascii?Q?GYOdn73hhLclwOwG7CBpZKRCGRSeh0VIyhXZYZjAGKor05c0CUu8iy0CZYFK?=
 =?us-ascii?Q?kIAoWeii5XiBmxwNxKxYstXNCL9KffCzTZNSvfQbpsB4CW6MTRBaaRs/X+qF?=
 =?us-ascii?Q?mG5Mx7p4wdwVs+mKA4Ktxu7Yml+2sCshQu7tjDsYj3cbQIRICoMlX5Usok/Z?=
 =?us-ascii?Q?SrBXJKNNblhd7aZUNizMGfc7DcJBA+hxtVSuGXtIVcfRrBodT61H04N85WIF?=
 =?us-ascii?Q?LJ/hH8JrNA8jGF/u5VfZYBYQ3Gat8rYhXcWmWyRUlaKd5JtfKSKS9c3ks5ED?=
 =?us-ascii?Q?1K8R3uEQv1+/gCz8r/MQCOZBYI3WAx5RX1gM8taAESuWSGik1AFL7v2wp8fQ?=
 =?us-ascii?Q?drRtJO9sBJ2HdmpUycFs7PEsvDR70AiXoirPQTe83HHX0CMARhw0NwjVSxi0?=
 =?us-ascii?Q?tWh87b324SPhNPQcbPUNjAUFPeCj4c+jKDkaVZjQb/S6vXT862FriSzWpiq5?=
 =?us-ascii?Q?s8p+UOMuSYpSVFn9xRnPOSegWEcPavT9bZtQkxd1uQ6I35+bxx8/ebU4u2Sl?=
 =?us-ascii?Q?ZrVTes3Xn82VQW2IEuDT59qDfMZB8c2SIHN4TTfa4ylgcWSRR+cSYrW036t0?=
 =?us-ascii?Q?V77PbuHWyOu8dVjuvUpsp/isbu+OF4dOL1OuY/qg7+kzqE0dIZ1VtZ9bE67x?=
 =?us-ascii?Q?Tim9OLFkK47wX3J3l78Ms+J6khcWjTQ/rjOgaTyYSPPxbviS43QLQ4E/LlQS?=
 =?us-ascii?Q?Ox6WwPYtwx+kENBPOxPQtUon8kPzWWIHRY1JepW+t4/liv+ZlPC73fC8z22S?=
 =?us-ascii?Q?yXyIpOrWFIzJIki5KMq03/S6NbObNloXeeTb/Hqy4QT2/6o/eOtBqwpMMlwr?=
 =?us-ascii?Q?fS+iTUFPvl9TEBe1HLFcT190u6hgGeeKZ9kT1P0WsBBm5q49vcf2I/LcxxtP?=
X-MS-Exchange-AntiSpam-MessageData-1: x+0I9ptEaKstkJFZ4uIvai8bm711cc6gqu8=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: af16742b-3c0c-4bf5-f54c-08df5980b811
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:22:29.5730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5+mANXuIEcoaafnDuPYj1mAsOwUjgd/lP2537Ki0AsIspp20+6ywiLH1BL4dxhIb+QIs4DSGqK1qHs0yW/I/J8hX3Ss8Rgx40fzVl1MOeXM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB3182

The TIPC name table uses the cluster_scope list to store the
following publications:

- User publications with cluster scope from the local node:

  __tipc_bind()
   tipc_sk_publish()
    tipc_nametbl_publish()
     tipc_named_publish()
      list_add_tail(&p->binding_node, &nt->cluster_scope)
    list_add(&p->binding_sock, &tsk->publications)

- Protocol publications of type TIPC_NODE_STATE (0) with cluster
  scope from the local node:

  tipc_net_finalize()
   tipc_nametbl_publish()
    tipc_named_publish()
     list_add_tail(&p->binding_node, &nt->cluster_scope)

When a network namespace is destroyed:

- User publications with cluster scope from the local node are removed
  through the following call path:

  tipc_release()
    tipc_sk_withdraw()
     list_for_each_entry_safe(p, safe, &tsk->publications, binding_sock)
      tipc_nametbl_withdraw()
       tipc_named_withdraw()
        list_del(&p->binding_node)

- However, code inspection revealed that tipc_service_delete() does not
  remove self-node TIPC_NODE_STATE publication from the cluster_scope list,
  leaving dangling list entries:

   tipc_service_delete()
    list_for_each_entry_safe()
     tipc_service_remove_publ()
      kfree_rcu(p, rcu);

Removing the dangling link by calling list_del() before freeing self-node
TIPC_NODE_STATE publications in tipc_service_delete().

Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
 net/tipc/name_table.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/tipc/name_table.c b/net/tipc/name_table.c
index 6fda36ab1766..73b032ba2f8d 100644
--- a/net/tipc/name_table.c
+++ b/net/tipc/name_table.c
@@ -934,6 +934,7 @@ int tipc_nametbl_init(struct net *net)
  */
 static void tipc_service_delete(struct net *net, struct tipc_service *sc)
 {
+	struct tipc_net *tn = tipc_net(net);
 	struct service_range *sr, *tmpr;
 	struct publication *p, *tmp;
 
@@ -941,6 +942,13 @@ static void tipc_service_delete(struct net *net, struct tipc_service *sc)
 	rbtree_postorder_for_each_entry_safe(sr, tmpr, &sc->ranges, tree_node) {
 		list_for_each_entry_safe(p, tmp, &sr->all_publ, all_publ) {
 			tipc_service_remove_publ(sr, &p->sk, p->key);
+			if (p->sr.type == TIPC_NODE_STATE &&
+			    p->sr.lower == tn->node_addr &&
+			    p->sr.upper == tn->node_addr &&
+			    p->key == tn->node_addr &&
+			    p->sk.ref == 0 && p->sk.node == tn->node_addr)
+				list_del(&p->binding_node);
+
 			kfree_rcu(p, rcu);
 		}
 		rb_erase_augmented(&sr->tree_node, &sc->ranges, &sr_callbacks);
-- 
2.53.0

