Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439000;
	b=vAln3fbnycgwKMF8l8Tx6S49Zj9GLDU27NABiDtE3S8FrM3w9/05aKcyNogVQLz/w3wn
	 uGt9racQ0ZLaZ2yvo168fq3fusnINyxX5/ia32OBEoAhb997UrI4r1jWV84bd0+JGgevb
	 HYvrflAKhWZ9Gjmf2Ic8qGYBRX9+Il3bD/hS0fVFQbPFKEq+zzMiszBQPaSpF4JB+xxBR
	 ApRqHVfB3UZzL1t/+S5ByfhhJZhJTg0srrqscLdLY/oyTbMNBLGyz6HeDKBfw/+FGgZv+
	 xF3c6EZ/uvlAo18kI3NHiN+UHDNlxCt4fQpO4PqUnqMp2aXXihg/+UfUv6C+QXSKYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CwLwSS4rhs8vSfBFg/m1aDZRE2LiqzhB4tooN4/4Yow=;
	b=fkh//x8wUhRAxCVwzzCPEyt9lMpOHXdx7qHZH0tFUBsqwzC6RZ+ejZUOTMFr2A6h1aq4
	 zd6K1mrjy6A6hBWJa7MXxDmwz5jxF1PujZG4uLBP+EEtjH5tU2dlPZxOdS6twKrLTpflC
	 5OrpfOlLDDW56oezL/WrAebZGQX74volafoH37VBtsQ22kerp/2NY0ggZya4PLT/UeTuM
	 s+c7emfy/IHAc2/z9RyG872fwTZAsLx2vQ3UxyEzOtqFtPlWlUEFoY4hZc7M4zCMGZoTj
	 fFwbXniojwHcOBm4R/kwyGJoXYWkf70rLUScw37+gJqJYQsrHE1bn9UluO5v1qkaBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hJS7+o7/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7FD606A333
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 02:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJS7+o7/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3547750eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 18:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438999; x=1797043799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwLwSS4rhs8vSfBFg/m1aDZRE2LiqzhB4tooN4/4Yow=;
        b=hJS7+o7/5d4S6ZiDsmqb7jE7hwyncLWloDtApinXPsjp6Man8HnHG9MBs/2XKOltJS
         JVs+WVLcfXU0bm0+o3k6ajkFce/hQaJ9gh28l5RswlY3aF2/thoO11VhTU3JG/CStCxt
         0BL8AiOy0GMUbo8nXUt5gnG/5AyUA41T3dS0KGyVAjZ1eEcSvDMOnPW5s0yx7o6knnmR
         D5lh4oalzeOdqSKsUFqpSxAVex0nJYY9t3LN7m4/Hc2bbhJvjgu6/9rsOU4rTgzMXogt
         uWIMcAF0yBincVSiM4XcNfm5T6hCvamcsyoN9x5rJMt9Wa0UNPlxuMqKZLq4N67k3dxj
         COSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438999; x=1797043799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CwLwSS4rhs8vSfBFg/m1aDZRE2LiqzhB4tooN4/4Yow=;
        b=jt6CEAxiFVCCf8GubeZpzkUmWoxuoCZNNhTJK1h9tL3qhbYXGVw26vF4uWNm1ZMFRH
         6zbsg6aRE0+PcWMEWFbFdbBGNCR+fet2YJ45KC8koa0kmxHmOqllKQxdEoE1CnjV/+SP
         rt4/+XovLUJJijrRs2GGSxrSVpWvCOkF3WZlyP8Rw5SVQ1dE+R/BVvwsFUiLUSKIRVI7
         B9CGIm2nea4jrLjBRjGSP5YRr3kLUMqsGST4Pn7cc4AQEp1Az3qAC4IVM8VLpYo5o186
         N2ErNnHIgQ6pXGJcWPQ2BfsbfywmtSysBHeWjah0mNXqt/a3Ta3G+jdCJE5PSwJJ8lH+
         zi4g==
X-Forwarded-Encrypted: i=1; AL+hErHX8yg/ZR5lNq3I4DRkBpT1OqM0AiAJILp+uzp67C3g2+rzwCC2WU5WviXLqhpBbclUTIAuEDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGNimp2t8JBgeo4+pQuGaszDAgoTZlpHzO0CEX/STHcFdciOBx
	Yavp2Ex6cW52386llARj/6OixktSmYZRwN54JZGEyNDiKAVjHPjSXXZw
X-Gm-Gg: AZFdTZepx7XMHU1WwMgAuqGpsvgFFaf6qsOmsuN6xXpkrhm7cY1xltyCmXzfNHh2EBO
	qiO68eQ22Vc3vHKofWMtQYrIy8F7ypw9akCM/wIXs89Zd1Vu1qofJHNDmS7OFLpTtBOx+NfpFzU
	96PXDra/wGBjBlRDuwibZqcNgiUOFHcWQcIIK94FmamQjdAT6OBL94etqktRynoccBd5jYGEGEH
	CoCSPlpmoJEBBss50Otn8NAFVpBTmOvrmLrvk5o4bwiuLKzcwaWuyKDz3cP3Wd8Y0itKtMOYgXN
	6caU1eGOE0Jm+b6oWTNettCn+3rTFZiEvwgUzT4UD6IzIYiWXbWsgpckLlNTS6CNG+c5oVhgjhI
	S2KPCAl+AVBf1FeMMP4fFTC9/EmGwRCBU55jz13SajFaEV1zlh4lCpaAvLgOncSQNrbOt7VRUtm
	VR9iX8u42mC5y1aaTxPOfl9dJN/Lxm+vYl7G4fnVc6pdk8kVPFDnS7Fw9N2Jo64oGeXI0S2gB0M
	AKjec2O9SclvEBMY7fAnnz6URL7VXfFZmtABi4PwDgvmwohd7ksyYt0Jz3FRsdCXLp051WA+qCr
	QpGjcyQWgdswhhL93MjTxj9gm5DU22S8CPfrNzo/J+/rFzc3MKFKPehDaezWwX6j12+8Cyomf19
	uXw==
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr4044313eec.4.1796438998567;
        Fri, 04 Dec 2026 18:49:58 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm17797155eec.10.2026.12.04.18.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:49:58 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v3 3/3] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri,  4 Dec 2026 18:49:42 -0800
Message-ID: <20261205024943.3657727-4-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205024943.3657727-1-koralilgun@gmail.com>
References: <20261205024943.3657727-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

A switchdev driver can stop the offload of a bridge port while the port
stays in the bridge. DSA does this when the last switch port leaves a
LAG that stays a bridge port. nbp_switchdev_del() then keeps the hwdom
of the port, and nbp_switchdev_hwdom_put() finds the port itself in the
port list, so the hwdom also stays busy. If the other ports with that
hwdom leave the bridge before the port, nothing releases the hwdom.
dsa_port_change_conduit() leaves a port in the same state when its new
offload fails. mlxsw does the same to a VXLAN bridge port when the
last mlxsw port leaves the bridge.

After BR_HWDOM_MAX - 1 such leaks, nbp_switchdev_hwdom_set() returns
-EBUSY for a port that needs a new hwdom, so the first port of a switch
cannot join the bridge. While the stale hwdom stays,
nbp_switchdev_allowed_egress() also refuses the port for each frame that
another port of the switch forwarded in hardware, although the switch no
longer forwards to the port.

Clear the hwdom when the last offload of the port stops. Make
nbp_switchdev_hwdom_set() skip a port without a hwdom, so that a port
does not take hwdom 0 from itself or from another port that stopped the
offload. The skip also fixes a LAG that is already a bridge port when
its first switch port joins: nbp_switchdev_hwdom_set() can find the LAG
itself in the list and give it hwdom 0. The bridge then refuses each port
without a hwdom for a frame from the LAG with offload_fwd_mark, and a
later port of the same switch copies hwdom 0. With the skip, such a
port can get -EBUSY when all hwdoms are busy; the previous patch keeps
offload_count right for that case.

When the last switch port leaves a LAG, the LAG now has no hwdom from
dsa_port_pre_lag_leave() until dsa_port_lag_leave(), while the switch
still forwards between the trunk and its other ports. A frame that the
switch already forwarded can then also go out through the LAG. A frame
from the trunk that the tagger marks with offload_fwd_mark, as tag_dsa
does, gets no src_hwdom: the bridge refuses it toward each port without
a hwdom, and the other ports of the switch get a software copy of it.
dsa_port_change_conduit() opens the same window for a port between
dsa_port_pre_bridge_leave() and dsa_port_bridge_leave(). The window
lasts for one RTNL operation.

The forwarding path reads the hwdom under RCU only, and
nbp_switchdev_del() clears the hwdom before BR_TX_FWD_OFFLOAD. A reader
can now see the flag with hwdom 0, and would then mark the frame for TX
forwarding offload to a port that stopped the offload, or set bit 0 of
fwd_hwdoms. Replace nbp_switchdev_can_offload_tx_fwd() with
nbp_switchdev_tx_fwd_hwdom(), which reads the hwdom once and returns 0
for a port without one, so that each caller uses the value of one read.
nbp_switchdev_frame_mark() and nbp_switchdev_allowed_egress() also read
the hwdom once, with READ_ONCE().

The fault was first seen on a downstream kernel. An out-of-tree DSA
feature there stops the offload of an isolated bridge port while the
port stays in the bridge, and frames to that port were lost. Mainline
has no such feature. An AI code review agent then read the mainline
source and found that the LAG case above reaches the same state.

The hwdom leak and the self match were reproduced on mainline with
DSA. The egress refusals, the reader race, the mlxsw cases, the state
that dsa_port_change_conduit() leaves after a failed new offload, and
both directions of the LAG leave window and of the
dsa_port_change_conduit() window come from a read of the source.

The leak was reproduced in a VM on dsa_loop, with a local change that
adds empty port_lag_join and port_lag_leave ops to dsa_loop:

  ip link add br0 type bridge
  for i in $(seq 70); do
    ip link add bond1 type bond mode balance-xor
    ip link set bond1 master br0
    ip link set lan2 master br0 || break
    ip link set lan1 down; ip link set lan1 master bond1
    ip link set lan2 nomaster; ip link set lan1 nomaster
    ip link del bond1
  done

Without the fix, the join of lan2 fails with EBUSY in round 64. With
the fix, all 70 rounds pass. In the same VM, a bond that is a bridge
port before lan1 joins it gets hwdom 0 without the fix, and lan2 then
copies hwdom 0; with the fix, both get hwdom 1. A local trace printed
the hwdom. With the fix, a ping between two veth ports of a bridge that
also holds an offloaded dsa_loop port passes 20 of 20. No kernel
selftest ran, and no switch marked a frame.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change, this changelog and the reproducer, and ran the tests in
the VM, under my direction; a separate model instance reviewed the
patch. I reviewed the result and checked the test output.

Fixes: 2f5dc00f7a3e ("net: bridge: switchdev: let drivers inform which bridge ports are offloaded")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 net/bridge/br_switchdev.c | 67 +++++++++++++++++++++++++++------------
 1 file changed, 47 insertions(+), 20 deletions(-)

diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
index 8de12d56452d..52b51b8753f4 100644
--- a/net/bridge/br_switchdev.c
+++ b/net/bridge/br_switchdev.c
@@ -11,17 +11,33 @@
 
 static struct static_key_false br_switchdev_tx_fwd_offload;
 
-static bool nbp_switchdev_can_offload_tx_fwd(const struct net_bridge_port *p,
-					     const struct sk_buff *skb)
+/*
+ * Returns the hwdom of the egress port if the frame can use TX forwarding
+ * offload to it, or 0.
+ */
+static int nbp_switchdev_tx_fwd_hwdom(const struct net_bridge_port *p,
+				      const struct sk_buff *skb)
 {
+	int hwdom;
+
 	if (!static_branch_unlikely(&br_switchdev_tx_fwd_offload))
-		return false;
+		return 0;
 
 	if (br_multicast_igmp_type(skb))
-		return false;
+		return 0;
+
+	if (!test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags))
+		return 0;
+
+	/*
+	 * nbp_switchdev_del() clears the hwdom before the flag, while the
+	 * port can stay in the bridge.
+	 */
+	hwdom = READ_ONCE(p->hwdom);
+	if (hwdom == BR_INPUT_SKB_CB(skb)->src_hwdom)
+		return 0;
 
-	return test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags) &&
-	       (p->hwdom != BR_INPUT_SKB_CB(skb)->src_hwdom);
+	return hwdom;
 }
 
 bool br_switchdev_frame_uses_tx_fwd_offload(struct sk_buff *skb)
@@ -41,7 +57,7 @@ void br_switchdev_frame_set_offload_fwd_mark(struct sk_buff *skb)
 void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
 					     struct sk_buff *skb)
 {
-	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
+	if (nbp_switchdev_tx_fwd_hwdom(p, skb))
 		BR_INPUT_SKB_CB(skb)->tx_fwd_offload = true;
 }
 
@@ -53,24 +69,29 @@ void nbp_switchdev_frame_mark_tx_fwd_offload(const struct net_bridge_port *p,
 void nbp_switchdev_frame_mark_tx_fwd_to_hwdom(const struct net_bridge_port *p,
 					      struct sk_buff *skb)
 {
-	if (nbp_switchdev_can_offload_tx_fwd(p, skb))
-		set_bit(p->hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
+	int hwdom = nbp_switchdev_tx_fwd_hwdom(p, skb);
+
+	if (hwdom)
+		set_bit(hwdom, &BR_INPUT_SKB_CB(skb)->fwd_hwdoms);
 }
 
 void nbp_switchdev_frame_mark(const struct net_bridge_port *p,
 			      struct sk_buff *skb)
 {
-	if (p->hwdom)
-		BR_INPUT_SKB_CB(skb)->src_hwdom = p->hwdom;
+	int hwdom = READ_ONCE(p->hwdom);
+
+	if (hwdom)
+		BR_INPUT_SKB_CB(skb)->src_hwdom = hwdom;
 }
 
 bool nbp_switchdev_allowed_egress(const struct net_bridge_port *p,
 				  const struct sk_buff *skb)
 {
 	struct br_input_skb_cb *cb = BR_INPUT_SKB_CB(skb);
+	int hwdom = READ_ONCE(p->hwdom);
 
-	return !test_bit(p->hwdom, &cb->fwd_hwdoms) &&
-		(!skb->offload_fwd_mark || cb->src_hwdom != p->hwdom);
+	return !test_bit(hwdom, &cb->fwd_hwdoms) &&
+		(!skb->offload_fwd_mark || cb->src_hwdom != hwdom);
 }
 
 /* Flags that can be offloaded to hardware */
@@ -221,10 +242,14 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
 	struct net_bridge_port *p;
 	int hwdom;
 
-	/* joining is yet to be added to the port list. */
+	/*
+	 * joining can already be in the port list, and so can another port
+	 * that stopped the offload but stays a member. Both have no hwdom.
+	 */
 	list_for_each_entry(p, &br->port_list, list) {
-		if (netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
-			joining->hwdom = p->hwdom;
+		if (p->hwdom &&
+		    netdev_phys_item_id_same(&joining->ppid, &p->ppid)) {
+			WRITE_ONCE(joining->hwdom, p->hwdom);
 			return 0;
 		}
 	}
@@ -234,7 +259,7 @@ static int nbp_switchdev_hwdom_set(struct net_bridge_port *joining)
 		return -EBUSY;
 
 	set_bit(hwdom, &br->busy_hwdoms);
-	joining->hwdom = hwdom;
+	WRITE_ONCE(joining->hwdom, hwdom);
 	return 0;
 }
 
@@ -243,9 +268,9 @@ static void nbp_switchdev_hwdom_put(struct net_bridge_port *leaving)
 	struct net_bridge *br = leaving->br;
 	struct net_bridge_port *p;
 
-	/* leaving is no longer in the port list. */
+	/* leaving is still in the port list if it stays a member. */
 	list_for_each_entry(p, &br->port_list, list) {
-		if (p->hwdom == leaving->hwdom)
+		if (p != leaving && p->hwdom == leaving->hwdom)
 			return;
 	}
 
@@ -305,8 +330,10 @@ static void nbp_switchdev_del(struct net_bridge_port *p)
 	if (p->offload_count)
 		return;
 
-	if (p->hwdom)
+	if (p->hwdom) {
 		nbp_switchdev_hwdom_put(p);
+		WRITE_ONCE(p->hwdom, 0);
+	}
 
 	if (test_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags)) {
 		clear_bit(BR_TX_FWD_OFFLOAD_BIT, &p->flags);
-- 
2.43.0

