Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797307741;
	b=YEnEIJ6iriGii/e+Y/bcGdJXvljebaZfDMnunwsx4pSFXYWqNum8arEfB6R1KaGqTEKZ
	 u5BuDgqMmPvh4gtSioVx7B2CKZQloadl0hDgjNj0huKmrmYIi+YeHe8hebQSJaioCvejB
	 8X3DSJ69p9NtQwd8daiGX32mc1tt4qjbKaMHdwvpA9/mnEndaPxfFv6+97VAIzSB7N7BP
	 Jjst8p09mM7ocrLQM61nW03/0U4RNdGoiIhQL164Fyd/F2dhnUsaWMt0/JE63PqErN1Vs
	 28gft/A2bgzJnSH6KWLNIX7hUOuEYCrhoTT3SR5lENmyr1jIXznaFz6CTppXZfn3RHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307741;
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
	bh=ln2Adrh4cZMN+nzifibq0x3RgQU5nemApvK91ICENc4=;
	b=i/nWYAxdVzIkmu81j6t94ZE9/UUhRB/xE1JL6HD79m30cSyaE+MnC2EnnvHklHuriobc
	 ks2u/Z749rkEYK5RoVui+chYtcy0egObGvkZMEaqsAATDK8gjj6/lk+qYWgVSIsK+WwfR
	 pec/wfmQzdUXaPuZVuyNSi15Fy6LQy8KM1uy03e0Ipu99qIkKyy7Mbt1UFTveZLPI8RNM
	 JSMkurZL6gIcMYPh3ji56PDHjlNICS2l5/jc2ShB8tysH3FDT84+xT+ZpSlw+ImElrXiz
	 QSfqoEgnds3R1kUkRJ3pCwjznEdVMreFsNHLTcbEBqdOvdOOd8cpuAvy9NfIVTFzyjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=f9REOUn7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.62
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010062.outbound.protection.outlook.com [52.101.69.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43462606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=f9REOUn7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkQnRXZlYZ35zDfwyVQXcH9MwY6/hQpc2nzdTrcSA+FUtI7Z36U8Zbn6y0Y0beL0OsxhkQ7yksGVv3a/aVNTeIllstywkbw9LEW0sxyvzn67WuUNlZBNN3VjfMj3dEcZ64tdbmpHnuodaZ9COx91E+iQLvOwDgzFWwZjtTUOrIvVKv2jAVCpkHgR7CceoxAf3QU7BMFzArKU409kzYJj/TaX3RbgjdAeHLG7iScFD4hakdNttbJq6Oz4uofPncxdkli0QuQ86zeGYp0ySn7FbUs3f/0c5e87K0BGR37Vsv00vnBUg5PI7RosUZ7NmsHNP8lJV60OYyeIWYK+gsos6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ln2Adrh4cZMN+nzifibq0x3RgQU5nemApvK91ICENc4=;
 b=V2dGuVXpOQIr9A7r8yl48H1gnLJf9RBWTkIrtu79QkYZ5Ds0dMRts4o5gvUaEgYj2IkbqbwDpTn3BV6fdlfY6/xBxftxHShnBOIM5eovHX23qaQI4f4Y0kIKoNY9/aih6jIfLq652OgV7J8QA1Xx1P6CishGmzlyOu348UN9OwDl6WqdootIoQkSTQgNCkkfXh4IJj2L5Rh66UFOOS1z6V+HQFjRpMntr0wgDMQ6ie55MvpVcRfpqsDVGXolnL3SkWqsWvNLm40Cuao+bqURSr6GSZoXmX8IY015vkOMLsQwOppVrGQPYWU5Ful8eVOPyc4HEWESE/yCzVHqx2JGYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ln2Adrh4cZMN+nzifibq0x3RgQU5nemApvK91ICENc4=;
 b=f9REOUn74TGw2vlRDeBATZegsDchItgbbKYw35AvTxRbzgcUbz0N1/tMojjT3nTgQ7wMabeyCjlfaysrNCeyOolUsPZbc6VDKy3N3B8JNvq9hLGomhO3OuuofYXJOujDg1JTx3ciIzuccuHSnzvAzOh3zOA31o8D1eWAUEzKJGMrfpqj7rlSwMaBvPuIJn3y+sC0xF/yHHIOSW5PaKHDVKO1vSHP6LOoPTUWjXZP+En+iMhEKYsztAH8i+gC1VCH2rM5jiyF2KwyLDK2Yv1uWjrS7uGYO9qf+E8sg9IqBkadkfX3AtT2JedWfxQznk2CYkccVWFum1eN3Eb7zB2zFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 VE1P189MB0960.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 04:08:57 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 04:08:57 +0000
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
Subject: [PATCH v2 net-next] tipc: remove dangling link in cluster_scope list in tipc_service_delete()
Date: Tue, 15 Dec 2026 11:07:58 +0700
Message-ID: <20261215040849.69048-1-tung.quang.nguyen@est.tech>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:196::11) To DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: DU0P189MB2369:EE_|VE1P189MB0960:EE_
X-MS-PublicTrafficType: Email
client-request-id: 86c9102c-1335-4ba9-9c1d-15f2b676ba74
request-id: 9abb9e80-81fc-4fc0-2a83-08df5a6123ce
X-MS-Office365-Filtering-Correlation-Id: 9abb9e80-81fc-4fc0-2a83-08df5a6123ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	89ZMy2EjeVU5P1E/CMrUmbau0Qaw9nFo2dfPH5zYmHXVitYkhj2PVVclAkRZW6bST/ZKICeS+9sd0krMMWszjt0F62XFpuA9MiPfDjWI4fyIFu28xoxsLxyG7wxrSAr+ahsva8KfxJaW33VDAweORw/DsYQOBRekyFRdXYxKD/3wj3hGf2tK4R/PvK2/GQsnwA9r97e1+r9PmzkWMpAtBtpPxvwEQkV8nZ31GF3cT1dpM4F0J5PIH55uyjwMetvJTwAIz/sAmkTannxT+wl6TQNhIiPAAb0mZnjAJBsgeLNm9EHlfmw88kF9PMthhTkdcqVVAEpF9KVnmr2rWTN/6E8CRfBjC215UNBg3OoqrGQqlvbA3GFiwoHOqN/tCVEr7zq2BQZ+SKn3gxwX61TAPRyXc0vQDIgCmufh8sVBwiMj/o7Co2cUp2FcGyahfeKz+XaGvBeH7xmtz9jLrypA1+96uPUzye36qeBM+MOOLfKFblgwOi6+BjaPoEo1V9T7miACMipYO2WvOTApD7mhBUDuSzETu4tz/iOHIsL2Om/uRDeCs/YRpPvd29mpKJJturxezlUMyPMIqv9llcdOkyCReGdqGR4CLJQh3F98DaG/4attSvvK4CooaVwuuWPS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Zsr8/5YCTmF4CsI9qZzrLGOJt2WLPbuvqP4qxnzObgnu9fFpaXjBryXAKVJP?=
 =?us-ascii?Q?8Hb1sz5XuilzRtQeydfq4RjCy+skMwio3iEEAqPxynTJXPUY/QLO7CccmocS?=
 =?us-ascii?Q?UCXhSiz2ywVSiXiyFkc6McNHZz8sARWY+c1vtaX02FUNTGzFRgz5B9HQ+XDN?=
 =?us-ascii?Q?hopA69/27Ies0TPKiGcpTMcdfCM9zPJyq0zDuXBjkZUnS8tu0mLxgk37156o?=
 =?us-ascii?Q?K1Y6RKZNezvPKzXUE/tRbr3B1Z5vN3f2GgzjoOFTRx8+DpyL7E/LUVGI4tj5?=
 =?us-ascii?Q?gHAzTjsOcMpgLmUpWopi/7N5X9+7BeHh3D4rAk6pi5mL+FKT+vW0hhsbPTKS?=
 =?us-ascii?Q?GDjtDOd3qi8I2sokfLgZ+WC9FH0IABLyn4sZ6twO9BgMgwi8kIzla/fmZEQg?=
 =?us-ascii?Q?eXhhZKiilCo4IvQSKIM6vYtqvJCC9B8c0A1YHATI8NTBXG+8gdJKYvSFrcq9?=
 =?us-ascii?Q?EkWLnVTd9e5g5Pq9NWA5Z2lltmr+W1THzw7kRq1YqRN1DE9ZixTRq+K93pAJ?=
 =?us-ascii?Q?Rjdo8EQ29F+f4Ra9djNDeE4qpmNJoIPo/4hAXtyW3K1DVpLBRIbL6yT6bXGw?=
 =?us-ascii?Q?FPSVXzfkAdyxEUcjze+DcY+Ly4ay/Dam3JJ+naVLsM56/Cdu3ACeGgq3rgYE?=
 =?us-ascii?Q?ZA/3RUflnAQdEF+f8lbz5e5Roih6S7L5/hjQtIpIUjE8UTBLdXblpt1Qods5?=
 =?us-ascii?Q?UGckdqt2d3BXA98QjdDnLE2HjsxPqnItm2U6uBPL727rbe4gbEH6om33/RKt?=
 =?us-ascii?Q?DZ5/+HlRZnptQSsG0sG6wj7qSI1RH7/QhdbgJNboSyCqemrl4zB+PlmPiQxa?=
 =?us-ascii?Q?4guO3FdihgCTtW8Fv+f6XfwRamQlOUbtmHwabCOmgozA6r2GVcZS7xzGyZq3?=
 =?us-ascii?Q?9w0hyHe9fFYYMZ2tqSFt51VM0tKTyccL6UzNx0w7iRiDLimdaYzrdoM+ebUN?=
 =?us-ascii?Q?359a4eOcKnKkPu6ke3M9b4c0OMO/sxfMSMZXynhZG9IQQ9nBwFrZqU9zRCmH?=
 =?us-ascii?Q?nUeBPTXVHDjWxF3pm9z9RrhYpQcby4I35afhs1N5LcHS4R3ywPRSVNaOrJnY?=
 =?us-ascii?Q?GpXZuRoAUq7eoZqlS2fi3ETMTd+jBnsyYKkI7+tTePQX6n4pRXPfifkgqaUH?=
 =?us-ascii?Q?w20kW06HLx8AFiJNQuyq2gzqc14w26U6JQGquPcrObhDGHI5BKGY9J4Mn7Ql?=
 =?us-ascii?Q?+GNvuu3OttfzfwJk0JEtVp1q4D1E6IMcN3+PjEQRwU1pzsddi+nJtyA4OmyT?=
 =?us-ascii?Q?mYn62LqwRTL3uRQ/p8EVcwY81JEDkwllpALzjRzpmJaQSe/nCure1+oh9caA?=
 =?us-ascii?Q?E2fqoGybyPmYG5Ih7Xfz5M5yFHPnOusTm5Coh44zotueiTZHNCs0IVQkGaDy?=
 =?us-ascii?Q?IleRuLAjT9oDv0AsFQPcIy8t0H0b9Hb5IMQF3PdaHiJ2PINQxRDKawmqG77H?=
 =?us-ascii?Q?mAU2THciNqeb+UQUWhQB11OUlnooQX+DKpFjh6XopidjYnvAtwnHME1LpOTF?=
 =?us-ascii?Q?HULTytA9aM97f3GPhaBNMMe+gTMoAqhq8wCaT5MAO2LZBKF3Uq1D3xKC7qcY?=
 =?us-ascii?Q?2Ux0pMfPEL0l58t5QibaudiAdf0KU78Snu6N1vefsfcU0UfcheHqsf8pzrQu?=
 =?us-ascii?Q?5Wd0KO4tJzxaP0oFFHupqcQ6omFwVw6kIj9NijTs7N2KpLe2/alYa5C66SkW?=
 =?us-ascii?Q?35dZ0NPWTSQI++f4bkPu9Ued1jKZbS3pNLvHUfgSw0lDE/es9vNqQzUcfG6h?=
 =?us-ascii?Q?uyXBJG6tRD4zo7f6Wa0roTD44r9CuaXkww0VEMqSkqecz/LeaGvNRwwsEFYD?=
X-MS-Exchange-AntiSpam-MessageData-1: x7Oa03OQHnbTRC54X9pU7e+derpKsfpX1xI=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9abb9e80-81fc-4fc0-2a83-08df5a6123ce
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:08:57.0161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y28LA8+0PoIiPU2H7nUQFi2X5649iMkWQX/Q0jml0G/uxP61mswhxnvBLPaEaAs7cYzYKs1z9oluTFSWwvDgm3yfs/6OBeltKKN64eJPRHA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1P189MB0960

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

As a defensive cleanup, removing the dangling link by calling list_del() before
freeing self-node TIPC_NODE_STATE publications in tipc_service_delete().

Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
---
v2:
- add more comment (defensive cleanup) to the changelog.
- use write lock before calling list_del(&p->binding_node).
v1: https://lore.kernel.org/netdev/20261214012221.44583-1-tung.quang.nguyen@est.tech/

 net/tipc/name_table.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/tipc/name_table.c b/net/tipc/name_table.c
index 6fda36ab1766..5ea431172006 100644
--- a/net/tipc/name_table.c
+++ b/net/tipc/name_table.c
@@ -934,6 +934,8 @@ int tipc_nametbl_init(struct net *net)
  */
 static void tipc_service_delete(struct net *net, struct tipc_service *sc)
 {
+	struct name_table *nt = tipc_name_table(net);
+	struct tipc_net *tn = tipc_net(net);
 	struct service_range *sr, *tmpr;
 	struct publication *p, *tmp;
 
@@ -941,6 +943,16 @@ static void tipc_service_delete(struct net *net, struct tipc_service *sc)
 	rbtree_postorder_for_each_entry_safe(sr, tmpr, &sc->ranges, tree_node) {
 		list_for_each_entry_safe(p, tmp, &sr->all_publ, all_publ) {
 			tipc_service_remove_publ(sr, &p->sk, p->key);
+			if (p->sr.type == TIPC_NODE_STATE &&
+			    p->sr.lower == tn->node_addr &&
+			    p->sr.upper == tn->node_addr &&
+			    p->key == tn->node_addr &&
+			    p->sk.ref == 0 && p->sk.node == tn->node_addr) {
+				write_lock_bh(&nt->cluster_scope_lock);
+				list_del(&p->binding_node);
+				write_unlock_bh(&nt->cluster_scope_lock);
+			}
+
 			kfree_rcu(p, rcu);
 		}
 		rb_erase_augmented(&sr->tree_node, &sc->ranges, &sr_callbacks);
-- 
2.53.0

