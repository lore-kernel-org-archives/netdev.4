Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864918;
	b=d+Jo+oFPYWPxSP9OG9rUbLC5SKLO48rvOzt9yIUI0YyiMY80cJ8dOa3Boxf28V2Zb9k1
	 rUwd6DvUedRZrvTHJfsOu7zfxNPTRe6D56cSv7nYJnB8A7+1sXQ9UJjC6Dakup1nXbpYL
	 cgQze9gIFjaKK1PGv9dZ0XtpFtkv767yMzDEwC/H7z57+mktXJ1Oj+RVQg5yrWiyHEovb
	 UmzBV4Hiq9q7dMzupT8fX6ESHfW7vxPCR34feiA/SEd3K4flnB5Hl8LGMur+G0wpvXoT+
	 D5CxU8sq7wNiZfGeESoOPA70dTE8z14WOuQ3fPfHikLk0hRwQyyNex+ivYpN3/cmiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M7AZwibrE3sNKP9V/n/q79Q00MIKV6L07oP6UR0ICU4=;
	b=yyFk9AHCpAspuKYyCAGtyRVGpx+amltQD0E7FLELAm3CNMYU/cd0eqYpbxxyb5VH0DVz
	 dXayv71Lkg0aEeNhka3c79OzLB7tRAbNvMOf5RM6VqGnPLHBVGA/4/8971uWZI9YzvCkU
	 ppe3N4KJWIxOPL8uryZ8fQe0Vuh+w4orpNVnsufz3ldF854IEVJFEdLguPkI4Gh1Qcx72
	 hjLsEgFglAEvYby/xM7UqpvFMGZd7l19+dlZNW1RMy8vXzzygJQ/FgrKbQZKueQNE5rlM
	 Z7Athk3TLUFtkCLAgI0FwaI8uR46Tx4WUTtMMWohUvEFbrDvh1eKAwsMTCquqr362NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DINWtKad;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5724606A681
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5724606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DINWtKad
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so525637eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864917; x=1797469717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7AZwibrE3sNKP9V/n/q79Q00MIKV6L07oP6UR0ICU4=;
        b=DINWtKadinIeOG8b6PWMtdfncnXAoa+9NvokPAI/mnv1xk7DSRBnZoOXNnLPWIzWxS
         4I+McYYp8ijAy7CwC1HVIBkMIHhQKkx3xeVSJLXi1amE95jb174IWcTdIPjfbYm9VCZ/
         fXVOSqsyTUOylZ2jnYXT32Hsc0p/FR9b94FSMiKG1KoCbdx+A0JbrSUVXmraDYldIz+5
         ngzGrskuVLjmiNqVTeXs2ycgHbIu4RngOrWI8Ncmkx4PTi1TYW1yfRKUjW+u8rfUcGwZ
         1kj25pu1HjzIAVYEjDsKt5T4OBQIF4st07RuuFSbqz7TbUA4seO30Jc4yaSelIg9mNI/
         TUHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864917; x=1797469717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7AZwibrE3sNKP9V/n/q79Q00MIKV6L07oP6UR0ICU4=;
        b=Bw2mmwOntwZBu+/fbT/7ty6PBeMftgWvezpWjdQvuk2S1FPdLBBRwc7w2Qay+KCyeW
         u5ruXHmYV14ji2b1x6Qq8D+NL78o+y8FM7fFj4nyBJ0hNZz9UPa1ynQcQ0hGtBJ0ngpa
         YXf9wuo2m+Nj01PQyzsrRney29VkC3WVU2Y4SyQwMs7SvDLAgiYq4sGkXyK4cw3BfQUA
         Qf5xNDPXuA8YHp9hMHzoousP4a4ZQFpiNskoPApDoXjhg9gXKKdGpb1OSudxJHQ897Od
         RSpm3ckJZY49hroL9OWr+sjzLSoZdMyAfxX9YYLuhA9lFws9b4W/RMGro4D1/CXrekmI
         qFaw==
X-Forwarded-Encrypted: i=1; AL+hErFoqGzQuLDIo/EYB/oUp1Lrsmz5Pphhwo+rujJozGFTmqrahD0sjAtxyyYUj30zeBO/pDYod3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsL7AboGck7Sv2Y30Nno2RTAVtNQ+pBy7W6J+0MON02b1mlDmk
	stJFXvs4y8niVRAKnbOrIN7Ktu2235tD2y/DpQ3RfnxNdyclViBqxyvO
X-Gm-Gg: AZFdTZeZ5ZSLO+p2uWxvZi+fnUiD9f/bbgtknhGjgHyaC+WFtgC1Dhg1u96iBzCuvV6
	Z/E6N3A1lM08rvYZGW0VccwFXnc8IbWFXSfIRqJbx4HfK1HTsx9BKSO6eND2S4SoieqRzcqd1Iz
	4QFSCce4Zjt7vO7M2Ka6jyokLHFI324NqqmUnEE6grzTuppDruJga/ocBgmnghQF4+9KBSUQCSN
	39xFPIhNGiU74ec5NEJzOjdqtgX+OrNU9efSJQsvLIEnwnS0PBNvjOEY3NpLsVeEZ81c/5s9qFs
	9T2wFzg/yyVCaeE5noDJy/29WyezVJYIJXki73W8nGcVNugqyxBVbeNhN6q1eO16GTvu49wqiy5
	nd51k3+eY1Lv6wXoMZ2mGysCL+HoC2Vcd9Hm39AMFVrGItNZY5ylFdqnx6MFpOdDX9iOQvkSG0y
	Xv+veF8LK+AKmrDRaa/wcsrghgYHFvXKuxD7H81uqN3R4oVMlBilRaq+Yto1LLwG9UD3/y+IfDz
	NoGw43QVlAIqoAAa/sEgcR5AWGiUgpWiII8fR451p0C4OAC494uwqfgCNoE6K4GKmz6WULG8yDD
	1c3yI2B8af7CBuWz723pakJiiF6ThGg5Qut/LViaQD0RmaN614zl6g2v88aTWzISays6xfKCqeY
	8WA==
X-Received: by 2002:a05:693c:20c9:20b0:386:c453:dfd8 with SMTP id 5a478bee46e88-389ccbc893amr1071750eec.14.1796864916827;
        Wed, 09 Dec 2026 17:08:36 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:36 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v4 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Wed,  9 Dec 2026 17:08:15 -0800
Message-ID: <20261210010815.1596371-5-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210010815.1596371-1-koralilgun@gmail.com>
References: <20261210010815.1596371-1-koralilgun@gmail.com>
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
LAG that stays a bridge port, and ocelot and dpaa2-switch do the same in
ocelot_netdevice_pre_lag_leave() and dpaa2_switch_port_prechangeupper().
nbp_switchdev_del() then keeps the hwdom of the port, and
nbp_switchdev_hwdom_put() finds the port itself in the port list, so the
hwdom also stays busy. If the other ports with that hwdom leave the
bridge before the port, nothing releases the hwdom.
dsa_port_change_conduit() leaves a port in the same state when its new
offload fails. mlxsw does the same to a VXLAN bridge port when the last
mlxsw port leaves the bridge.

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
switch already forwarded can then also go out through the LAG. No frame
from the trunk reaches the bridge through a bond in that window, because
__bond_release_one() unregisters the RX handler of the port before
bond_upper_dev_unlink(). dsa_port_change_conduit() opens the same window
for a port between dsa_port_pre_bridge_leave() and
dsa_port_bridge_leave(), and there a frame from the port that the tagger
marks with offload_fwd_mark, as tag_dsa does, gets no src_hwdom: the
bridge refuses it toward each port without a hwdom, and the other ports
of the switch get a software copy of it. ocelot has the same LAG leave
window, from ocelot_netdevice_pre_lag_leave() to
ocelot_netdevice_lag_leave(). The window lasts for one RTNL operation.

A test in nbp_switchdev_allowed_egress() that takes src_hwdom 0 as "not
forwarded in hardware" would stop the refusals in the window, but not
the duplicates, and it would make duplicates on other drivers. adin1110
and icssm mark frames from ports that never call
switchdev_bridge_port_offload(), qtnfmac marks each frame that it
receives in qtnf_classify_skb(), and icssg passes the bridge device as
brport_dev to switchdev_bridge_port_offload(). Their ports have no
hwdom, and the bridge relies on src_hwdom 0 to keep frames that the
hardware already forwarded away from the other ports without a hwdom.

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

The hwdom leak and the self match were reproduced on mainline with DSA.
The egress refusals, the reader race, the mlxsw, ocelot and dpaa2-switch
cases, the bonding RX path, the state that dsa_port_change_conduit()
leaves after a failed new offload, the LAG leave window and both
directions of the dsa_port_change_conduit() window come from a read of
the source.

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

