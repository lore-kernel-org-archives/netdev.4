Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690905;
	b=WeXorHZ/OPJfWBzkeg54ERapuZCe++260C6EbokFFPwWieFHhLSehnYp6ptu0L5JZpLB
	 hwGW5BMUgxYgfSm8Fl8yXahbyi/G2aY3DIi1F6x+K8aBET2D401QtnEgYe9ONhTs6kCXq
	 WuGkfTKRlF7vuGvbryLHrwuvnJU0qAFiClMrtHXGVRyNmM1a63CBi5HxxpdTcuARS3EWb
	 x5OobiFe83JhlorjSokHvwB/2goYMPvDlQkHBArVIEWc27thn/DvOzrrk0Ut2YeszXTVa
	 aNkYk7mFahbP4DzgJVreM1k/4KEURmAf1BOX9yJ9Rp62RHfZTZRQEobqtK8nCIzCahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t6k77vnOsB4XAOyNQJLRQ9FG7NN4kv6LLV5DOYJ5qQM=;
	b=YGd8nOnJkgSuKCoxMGpzFdzd13+I0os8/Fu/0ATDdJBLhjxSRffAomUlYXwXSrgGAoPD
	 s+Q51G/g985NlY4+eBFGWbe9aUw9rasWct8BnndE91L+GdbkOv7SRVU1fzDm4oZoavcr4
	 OnqEj8fI0WR/GrdYH1cTHEWG6HYC/DCNHL0JRxS3iJzEXdfnEwBGwKGb3HoJXqOkoAqGN
	 ywX9c4bWXv2XOPGgGUymK/MzvONYS6UtysZn0PZ3OqJa9Qb8ykN3JEaTikD9OMniC7XNQ
	 ceLeE0Gc2EIlNanZOOcZ5fJWk4Gd2+gIkvQG3PFPkHuZr6iqhxMENpyNyriWHKq9XAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWFrNORf;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF48A606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF48A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWFrNORf
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55db674106fso3179301cf.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690904; x=1797295704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6k77vnOsB4XAOyNQJLRQ9FG7NN4kv6LLV5DOYJ5qQM=;
        b=OWFrNORfMQFHVeUl1iMgx2QDZ9XC6WaHvBB1EV75KC085HN72y3bnXDyeQyGmKUDUG
         ygawUKLGbvM0zIgfDAeem5KVHYBPksyGM7VkPHFwUB0ZRJDOVmv4AKo/zjJpXAgWoRNO
         7AsLG3wa5aMzxg4EvMk4lU4trWyVCTZjASxW130YX4hnzovsdyYNMw/s9EQpy1AL0MSA
         5hPbjT9WdVKtl+BiMxzD8Nk9eUXN1TvJ58jlbIdOPvKLYq0dVeRuQnXBB909ARtMjJdC
         13eAmjfdzxQeR4p5m04vmlbf3ahOsuYkax2DPFaNmH07ZfgE+b6cigRC19MnC44GN4Mn
         YKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690904; x=1797295704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6k77vnOsB4XAOyNQJLRQ9FG7NN4kv6LLV5DOYJ5qQM=;
        b=BXQ4FX3gnpMncUCT2Mfjwpxk9B8ISRYAbTqfDfsyECbzSQZREhdETHR7Vzo0tFe7VV
         ZMbWiA4ZtfsSSaK77CB9tVpzCq8OIXueqLvKNdUTpRZwZLV9PJC8xqa0ISqifPN/dQSX
         f+6gBPbtkl4Jh1p5ct06XhA5/kVyBgGbhvVj0C1tOxjVrxRjlEGSR6U0Ipgvv3DV1Zwo
         pJaw3a9lemCFCBsbF5gzFD5CSYXNyeqw597/Z9hICyUdNdd7NdnijD6ekMa/ozKu5C61
         aCevFtp4a8YeKBZH6bOgGPlr86v+7EjuwnCKT/w1tJs/zvjha+2DvaElJApwIFJ0FRqF
         PU9g==
X-Forwarded-Encrypted: i=1; AL+hErGzFViFQHNZi+zKGF4SYDTBPUXqW2qW8J18zicZAEhHk+V6HVCf5z42YEuyTcCMjn0noWwnF6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kc63nR0gHpT9U8E/tqgJtAlZkyUFYdJPbT3JbfrUwWdtJrLke
	8oIzL8QhYLraK037i6brpv9OiUE2p2GzNwfRzKbXMooWEvjsgwFWxiTl
X-Gm-Gg: AZFdTZf65fNaXmE95MGjj48lRA5XN8Z1UqD2Z7LHWqqdcpxCy/ovdLa511Zu5ZK+F3N
	YZ7Hk82ISC/n9Ak7KxtrzQamNFs+rZu27p0k32+tfTr1afdD+mwqHBkXgvEGBYac2wMeBcJ/JP0
	c6hynef818gbddlIW1FJBL9Nnq3cQFT4pnxZTVAzcMNRRV96HAuIwLU6mIfpsg9Rmc5tcM58LFC
	IWicaz0yBNvAOHEOzLtKVswhW3l4tsPyq5mRuRuMiKD5+tiTwk2ajDXFotl+uu7K0E7fVnUDZRx
	+XWUd9ZaJiFN0YceFGgdnT1M/KRy3uDuLofYxsYsmgYRfgNwxq5eiWfgHv792Gj7wOsp9mjUjFm
	FBFIFNwVCS7NFwwLvF4NMd5wiQl6tPLnjFKoSc+Jt4iexx8AZtszUZszEBAPWVpO6e+PkAyGX15
	7thgXDSKNThIcxpsuoMonR0zoED37EgaaccpZlnifgGH+6rHlo7TNyJySzpOWgURdJ4RuSPUbZ2
	qgmEkkjOoqPWP/+vt6NDXiwGgNhyiZATJWmaasiF+5rHuxqKcuRvj9rhDj2V5Q8QD5/5rwqHkUu
	8+0v2IQx6J8/BJbS1qsEER+dCb7IQQ/0+xgywE7AnSZsLh135n3Nxxc=
X-Received: by 2002:a05:622a:1f17:b0:55d:37b2:3a0e with SMTP id d75a77b69052e-55e67af7e8fmr19046941cf.34.1796690903595;
        Mon, 07 Dec 2026 16:48:23 -0800 (PST)
Received: from i4-l-hqh5357-03.ad.psu.edu ([130.203.139.71])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm102902891cf.14.2026.12.07.16.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:48:23 -0800 (PST)
From: Dingisoul <dingiso.kernel@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: [BUG] net: bridge: use-after-free in br_dev_xmit() when skb_vlan_untag() replaces a shared skb
Date: Mon,  7 Dec 2026 19:48:20 -0500
Message-ID: <20261208004820.3727920-1-dingiso.kernel@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kernel Maintainers,

I hit the following report while testing current upstream kernel:

KASAN: slab-use-after-free in sk_skb_reason_drop

on commit: 55b53566aca7 (2026-12-06)

Root cause: br_dev_xmit() -> br_allowed_ingress() -> __allowed_ingress()
calls skb_vlan_untag() (net/bridge/br_vlan.c:593). Its skb_share_check()
clones the skb and calls consume_skb() on the original, dropping the
bridge's reference. __allowed_ingress() does not hand the clone back to
its caller, so br_dev_xmit() is left with the original, whose reference is
already dropped.

br_dev_xmit() therefore keeps using the original skb and passes it to
br_flood(). The port's ndo_start_xmit (dummy_xmit() here) frees it. That is
the "Freed by" stack below. The other owner (pktgen) then drops its own
reference on the freed skb, which is the use-after-free. The clone is
leaked.

A similar bug in the receive core was fixed by c0bbbdc32feb
("__netif_receive_skb_core: pass skb by reference"). The fix below follows
the same approach: pass the skb by reference through br_allowed_ingress()
and __allowed_ingress().

Proposed fix (not yet a formal patch; happy to send a proper one if this
looks right). With it, the reproducer runs clean under KASAN (also with
several concurrent pktgen threads), and the frames are still forwarded to
the port:

diff --git a/net/bridge/br_device.c b/net/bridge/br_device.c
index 0a1ce9e59..07e188333 100644
--- a/net/bridge/br_device.c
+++ b/net/bridge/br_device.c
@@ -65,7 +65,7 @@ netdev_tx_t br_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 	skb_reset_mac_header(skb);
 	skb_pull(skb, ETH_HLEN);
 
-	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), skb, &state,
+	if (!br_allowed_ingress(br, br_vlan_group_rcu(br), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_input.c b/net/bridge/br_input.c
index b5bd9d680..74f8436dd 100644
--- a/net/bridge/br_input.c
+++ b/net/bridge/br_input.c
@@ -107,7 +107,7 @@ int br_handle_frame_finish(struct net *net, struct sock *sk, struct sk_buff *skb
 
 	brmctx = &p->br->multicast_ctx;
 	pmctx = &p->multicast_ctx;
-	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), skb, &state,
+	if (!br_allowed_ingress(p->br, nbp_vlan_group_rcu(p), &skb, &state,
 				&vlan))
 		goto out;
 	vid = vlan ? vlan->vid : 0;
diff --git a/net/bridge/br_private.h b/net/bridge/br_private.h
index 97ad9d7ba..dd686cc05 100644
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -1722,7 +1722,7 @@ br_multicast_ctx_options_equal(const struct net_bridge_mcast *brmctx1,
 /* br_vlan.c */
 #ifdef CONFIG_BRIDGE_VLAN_FILTERING
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan);
 bool br_allowed_egress(struct net_bridge_vlan_group *vg,
 		       const struct sk_buff *skb);
@@ -1847,7 +1847,7 @@ static inline u16 br_vlan_flags(const struct net_bridge_vlan *v, u16 pvid)
 #else
 static inline bool br_allowed_ingress(const struct net_bridge *br,
 				      struct net_bridge_vlan_group *vg,
-				      struct sk_buff *skb,
+				      struct sk_buff **pskb,
 				      u8 *state,
 				      struct net_bridge_vlan **vlan)
 
diff --git a/net/bridge/br_vlan.c b/net/bridge/br_vlan.c
index 6f6b574a3..dd6cc7824 100644
--- a/net/bridge/br_vlan.c
+++ b/net/bridge/br_vlan.c
@@ -575,10 +575,11 @@ struct sk_buff *br_handle_vlan(struct net_bridge *br,
 /* Called under RCU */
 static bool __allowed_ingress(const struct net_bridge *br,
 			      struct net_bridge_vlan_group *vg,
-			      struct sk_buff *skb, u8 *state,
+			      struct sk_buff **pskb, u8 *state,
 			      struct net_bridge_vlan **vlan)
 {
 	struct pcpu_sw_netstats *stats;
+	struct sk_buff *skb = *pskb;
 	struct net_bridge_vlan *v;
 	bool tagged;
 	u16 vid;
@@ -591,6 +592,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 	if (unlikely(!skb_vlan_tag_present(skb) &&
 		     skb->protocol == br->vlan_proto)) {
 		skb = skb_vlan_untag(skb);
+		*pskb = skb;
 		if (unlikely(!skb))
 			return false;
 	}
@@ -602,6 +604,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 			skb_push(skb, ETH_HLEN);
 			skb = vlan_insert_tag_set_proto(skb, skb->vlan_proto,
 							skb_vlan_tag_get(skb));
+			*pskb = skb;
 			if (unlikely(!skb))
 				return false;
 
@@ -670,7 +673,7 @@ static bool __allowed_ingress(const struct net_bridge *br,
 }
 
 bool br_allowed_ingress(const struct net_bridge *br,
-			struct net_bridge_vlan_group *vg, struct sk_buff *skb,
+			struct net_bridge_vlan_group *vg, struct sk_buff **pskb,
 			u8 *state, struct net_bridge_vlan **vlan)
 {
 	/* If VLAN filtering is disabled on the bridge, all packets are
@@ -678,11 +681,11 @@ bool br_allowed_ingress(const struct net_bridge *br,
 	 */
 	*vlan = NULL;
 	if (!br_opt_get(br, BROPT_VLAN_ENABLED)) {
-		BR_INPUT_SKB_CB(skb)->vlan_filtered = false;
+		BR_INPUT_SKB_CB(*pskb)->vlan_filtered = false;
 		return true;
 	}
 
-	return __allowed_ingress(br, vg, skb, state, vlan);
+	return __allowed_ingress(br, vg, pskb, state, vlan);
 }
 
 /* Called under RCU. */

The reproducer and .config files are here.
https://gist.github.com/dingiso/fec6f2515b4ec885dadbbf83ccf2100a

I'm happy to test debug patches or provide additional information.

[ T8176] BUG: KASAN: slab-use-after-free in sk_skb_reason_drop (./include/linux/instrumented.h:112 ./include/linux/atomic/atomic-instrumented.h:400 ./include/linux/refcount.h:389 ./include/linux/refcount.h:432 ./include/linux/refcount.h:450 ./include/linux/skbuff.h:1299 net/core/skbuff.c:1212 net/core/skbuff.c:1241)
[ T8176] Write of size 4 at addr ffff888023b21edc by task kpktgend_0/8176
[ T8176] Tainted: [E]=UNSIGNED_MODULE
[ T8176] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[ T8176] Call Trace:
[ T8176]  <TASK>
[ T8176]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[ T8176]  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
[ T8176]  kasan_report (mm/kasan/report.c:595)
[ T8176]  kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
[ T8176]  sk_skb_reason_drop (./include/linux/instrumented.h:112 ./include/linux/atomic/atomic-instrumented.h:400 ./include/linux/refcount.h:389 ./include/linux/refcount.h:432 ./include/linux/refcount.h:450 ./include/linux/skbuff.h:1299 net/core/skbuff.c:1212 net/core/skbuff.c:1241)
[ T8176] pktgen_thread_worker (./include/linux/skbuff.h:1330 ./include/linux/skbuff.h:1339 net/core/pktgen.c:3550 net/core/pktgen.c:3728) pktgen
[ T8176]  kthread (kernel/kthread.c:436)
[ T8176]  ret_from_fork (arch/x86/kernel/process.c:158)
[ T8176]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[ T8176]  </TASK>
[ T8176] Freed by task 8176:
[ T8176]  kasan_save_stack (mm/kasan/common.c:57)
[ T8176]  kasan_save_track (mm/kasan/common.c:79)
[ T8176]  kasan_save_free_info (mm/kasan/generic.c:599)
[ T8176]  __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
[ T8176]  kmem_cache_free (./include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
[ T8176]  dummy_xmit (drivers/net/dummy.c:68)
[ T8176]  dev_hard_start_xmit (./include/linux/netdevice.h:5457 ./include/linux/netdevice.h:5466 net/core/dev.c:4070 net/core/dev.c:4086)
[ T8176]  __dev_queue_xmit (net/core/dev.c:5102)
[ T8176]  br_dev_queue_push_xmit (./include/linux/netdevice.h:3485 net/bridge/br_forward.c:67)
[ T8176]  br_forward_finish (./include/linux/netfilter.h:325 ./include/linux/netfilter.h:319 net/bridge/br_forward.c:80)
[ T8176]  __br_forward (./include/linux/netfilter.h:325 ./include/linux/netfilter.h:319 net/bridge/br_forward.c:130)
[ T8176]  br_flood (net/bridge/br_forward.c:352)
[ T8176]  br_dev_xmit (net/bridge/br_device.c:109)
[ T8176]  dev_hard_start_xmit (./include/linux/netdevice.h:5457 ./include/linux/netdevice.h:5466 net/core/dev.c:4070 net/core/dev.c:4086)
[ T8176]  __dev_queue_xmit (net/core/dev.c:5102)
[ T8176] pktgen_thread_worker (./include/linux/netdevice.h:3485 net/core/pktgen.c:3603 net/core/pktgen.c:3728) pktgen
[ T8176]  kthread (kernel/kthread.c:436)
[ T8176]  ret_from_fork (arch/x86/kernel/process.c:158)
[ T8176]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
(Full KASAN report, including the trailing slab/page-owner info after this point, is in the gist as kasan_report_full.txt. Lines starting with "?" above are stack-scanned frames, not reliable return addresses, and have been omitted here.)

Best,
Dingisoul
