Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037322;
	b=ag/5AweWZxzdiT+W8tofzCJgS56QqWhsOWBat1gIBFYRH6XXStoCrLlU5plpQ1rSXETO
	 RN7bGhD2TU233sAt3WOYtLanyotjHmtm0zTKH3RNdhg6XAC42W7eOOsdE7/bXGQsYPjk+
	 OB72OVVkxgkUGBs8f8QMNkrvJBfH42v8+77nm92Po/JMfEG/vaO6d41DxQ52vWfsMmOlj
	 4MPPCTWj38ZzPBMe2X21kCnIzJu3d/kqJWrnY3ltarGmdz9s768K9jvbAC4a/pHLtmx8H
	 AIOlP4LsHHHn92yiJVfKlDBOtKohc2PlSJrx5BR5Z08sfbl4MbzqhInzDrcK3gAqFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
	b=KqAKomM5EOIHwoKsshFh4j3mvhv5k0Ks5h+Gd3zXeEaINVDRs9wrXjWwUOlzuBzT5XpQ
	 yhPwOpMyj7USdBQANtLOIKblhQjerPOF4nqLLPvQAvbQcGKl47UTQuLP0/CD3qRKnZCqK
	 q/2jOrh/CJHA2cFg54kx5plTqwGZ7DxuX/IVzQX0i4EAu3bCCew5bHhk9F+AebcS/19KT
	 fVPI/d4Fmo/ZmtVW0n+qulslE4qhGzPIox7VrEznpY13F1rYYWtmFdV0C/Gc6fBtwBGl2
	 LrJeWnex8NVhigfY8rC9gE79NY1YDFSFoVSE6V8P/eBnou0fkaH5C8/s7IjevSXptcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLOB0zwx;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FD6606A334
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLOB0zwx
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso2199679c88.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037321; x=1797642121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
        b=yLOB0zwxKko+SyAJ7AXguBMjafsGCTByz8ul3QluSVuTcBmnwN9JH8gFDOqsb6ZANy
         cO+49tEFtk8a2q86Ua8vofOy1fDY8iUiISkJtK9tZ2GqiFjBWZ/HTAUJPtBDtDUGH6aO
         55XgakXacE9m74Vu1lN4pP4YwKZf2DCtEDFPW/o15xqcgxpAECjbxrknXzRI2a7F5FX9
         f+pXZQKEYuUrBwxrFHSpd9h2K543uIcFOVVdPq2nRn8L76TLBVh3gNY7VS5ON7ovJZ6E
         74HqVsnTunYBIQqWXEd1sjFLEX0JU9+zcOqAInWwutUbGjyJC7Wm9n5nVwcSS37uMZhP
         Rg6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037321; x=1797642121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xB53NPwvXL0c+X4TO7cWDLl1JnvqjwCdQ+8aEHC4GrE=;
        b=F5UuRCl7E7BPf8REUgRh3HgJdNt1PMLmB/Sd7PYAz0CCc3k1S5aZmQsySQoESamlWx
         /bfIvxGJ05XHLCLwR/IkJEH/oSvzR9fmkjdyf8qCYPLLIXkbDvSYHjP4kvb4CmkrHtuk
         lvTcPkP3LtXPsl3tu7PETikcLb0oY2XpjTJ8rSgTmRDUbUSbBPi6eac9Csz3ZqhA3TGp
         7erWxIo3IK33Q/q36r7sHVkfQR6rVJ2Gljx35lz+ZQC6SkyhA44vn8nr6bxQfeMyqEuA
         YecyYOHplE+XhG2fqqkYAH5qokmV0jRAuhp1swCIqYIfscaqBY2infeoaz4Z+DL5BT2/
         YvTA==
X-Forwarded-Encrypted: i=1; AL+hErE6RDXegNyRDUTdhRikJ1xNl+EZlzDdsBpXpINjJhOnKPYu8ZoJ3nVehVkiEM5AoTib56jlAGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFojaGS5djFr2I8QR7cfqoAjhlLb9DgsZ+3FCqvnU2a7dNrRz1Q
	5SntB/ajbmzMHjHDyMv+X8++vLaQq5LHTuvYXFPLv2vImqZdNijz+eQM
X-Gm-Gg: AZFdTZcbmPhsf3LohuZKaHAIoB39SNW2fzCugX7aVn7TQIkysi+URImir4grpeYp3Yp
	5P9ZrgtyuCIO+KziOke2+XfpywJuSERXUACjuPvFyaExfrhKzeLmTLiukgwBHRuU5D+EQ17Vxx2
	Ajb0dArTWO06vDYziQGE05o3Jrign3d8R2f8ZRWZXwPeSFmC6n5Ie45C/y6YWM0uzjaw+3U+438
	BAU9iCcYhwPTt1uSMqeGAQn6K45tVEr4RQHHPe5nIUEP2K+N4mR0Gn7swdhLRkdbjZ5gioSp+vV
	TsdzV2Sh19/XBW4275hBGAwuuOt7YyZwMi+DH6zGfDWx4HxXp/P6reCt2szv1tFiMOvhpDzjFcR
	hrRaHGVlePp040WX9C/2i6OSxqyV9C137sDlGYi/w3ivctep5J2sz4r2Zg+f9azslRv8p/27bjj
	a5ivo2eaNQRh46gczJZF0dH2k/IQajh+kv9AKkBPDSdILl/sWfVRkKq/lV8Uem2LvGTdxeYCBPo
	2t2UhaW8qKbyP7QbsW/pWTCpV+DQBpxbjqzHM8FxjZxX7jE4SuqYJE40yTs+SLJNQTKye/gAil+
	vueM6554Ru98r1YZFyE2NS6KYXSoe6iPHm64eIEF9MFNX04oYNZhsfN78V6JFqGq8iFAe+aSjcn
	4Nrk20qi/DFgvTkm6dzTgp/w=
X-Received: by 2002:a05:7300:6d08:b0:386:688:7f25 with SMTP id 5a478bee46e88-389f634421cmr419795eec.18.1797037320702;
        Fri, 11 Dec 2026 17:02:00 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm940398eec.8.2026.12.11.17.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:02:00 -0800 (PST)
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
Subject: [PATCH net v5 4/4] net: bridge: switchdev: clear the hwdom of a port that stops the offload
Date: Fri, 11 Dec 2026 17:01:42 -0800
Message-ID: <20261212010142.3570196-5-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212010142.3570196-1-koralilgun@gmail.com>
References: <20261212010142.3570196-1-koralilgun@gmail.com>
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
dsa_port_bridge_leave(), and again when dsa_port_bridge_join() joins the
port to the bridge through the new conduit, from
dsa_port_bridge_create() until switchdev_bridge_port_offload() gives the
port a hwdom. There a frame from the port that the tagger marks with
offload_fwd_mark, as tag_dsa does, gets no src_hwdom: the bridge refuses
it toward each port without a hwdom, and the other ports of the switch
get a software copy of it. ocelot and dpaa2-switch have the same LAG
leave window: from ocelot_netdevice_pre_lag_leave() to
ocelot_netdevice_lag_leave(), and from
dpaa2_switch_port_prechangeupper() to dpaa2_switch_port_bond_leave().
The window lasts for one RTNL operation.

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

