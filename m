Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853155;
	b=3OA9V6gZZdBO6Va8BCyncdc/b2Sog/wvh5XctT9ErGb2NaL/CEK07Ra1KBzbNEMW1ktO
	 rSRCBdU4fViVroMWO3/Q93RkKC4qdVl+p80MJdJWuWWPGKEB7CrFls/ipzhdIdVE176IX
	 tmex2QekqO/7XtFeMaiAO2Lr3rNeEubgXCGa7gXkj7b6+IsX6z2Uk9fk03XlF/D2nS+GW
	 yv0pNWXpBpteuJhBEgC01MAOjFY9fHvoYpnMj9ZELc5Bfe6dGhQc7m1jg6OEhHCg2s1cy
	 5bYBfpRGBV2v2GM6TBMYPvA3OJ1ezO1QEcriOoba3t6R+/rGAC5bKLVzyNSjQ+MepEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=lLWXjXqJ9zbuEXm8Xxu5BjY5WB64ucU+LR5rR2V1bTs=;
	b=p4SmrZeO+Ad7OLiqFtfbuHATF1utGd6Byt0Ek6Paa1MNWwOdSEohkH02/aJvSoCSpCB1
	 Wv5ocjnSzQcp1iPoyrdomdmLxb3PSzEqkPvDBvLWFfN4MJGzo8+UBqubS//kNJufniAGx
	 hDGL0/iCnDd8dEwuKHtI18G0aXBDbAzxiLaEj0mEzEyvaixgXvCRk9A8mx0ceETeGw5FU
	 IGPutpwGOqvKO2ghjFRgJvhyLriJ2DkREmyJWMm8oAEH0XbiXbtK6usOJ2U1GNYal22QN
	 bY8fRI5PoKbcjCqt5qsMiZopV56NUO4iAQVMP01pK1nSonifpEN0LntpC52CQnzMZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=mhZP8aYq;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B262606A31A
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B262606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=mhZP8aYq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796853155; x=1828389155;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=nN5RQeZi0Ng/UvDmAZgrNvNpD5BPlmLG40G3aP3QqkQ=;
  b=mhZP8aYqFSMJsh9DxMyDny+UvJM7h4QCGjMsCHXjdQezy86iUOLDWAQM
   7Pt87yp/eTN7mQs6vu7El6HLKQUn+/BTvOSrqB1LAFDiwvSfKOMqvCpR0
   BgeeV0CiGKqqgXfg+Jbn4Dx0pinaGD9PWvb7D0/1p+U9WLUvamwzL9KzL
   gwVE+kEirbDMDUG2QyQp4Cwul2U6JWxM0uZpgp6J3q4wlb/GPoapv/ZqR
   Idzn0E50v8+Dn7aNMaaXRsW7yk3CttJV9+lbz/c7ouK/XsQAq6XCaemsP
   N58p6A5/O7nAn60tihuoBzytqfQjmcunVPQyfav8VgY37tmKKx0Z+fqIE
   w==;
X-CSE-ConnectionGUID: o/PFaNY2QCmmymLIXISAtw==
X-CSE-MsgGUID: Ktp3oi9TTfy8x8MmrgyHCw==
X-IronPort-AV: E=Sophos;i="6.29,87,1794898800"; 
   d="scan'208";a="67698722"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 14:52:29 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 9 Dec 2026 14:52:27 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 9 Dec 2026 14:52:25 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Wed, 9 Dec 2026 22:52:23 +0100
Subject: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
X-B4-Tracking: v=1; b=H4sIAJbNGWsC/4XOz2rDMAwG8FcpPtcjkuOk7anvMXawZWURLH+wg
 8kIefeZXDbG1h4/PuknbSpxFE7qdtpU5CxJprGE+nxS1LvxnbWEkhVW2ACg0Wl2cbV6CF77KKE
 MfLDLrIOvrx6sI2NrVbbnyJ2sh/yqRl70yOui3krTS1qm+HmczHD0T/UMGnRdeVuF1rcO6D4Ix
 Yl6mV9oGg4347eFFfxvYbEAW3LUkXdN+MsyP60Hf5liXYyl1iJ3DV5+W/u+fwHtFV3jZAEAAA=
 =
X-Change-ID: 20261123-sparx5-mdb-bridge-leave-db49b15ac354
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>, "Casper
 Andersson" <casper.casan@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	"Haoxiang Li" <haoxiang_li2024@163.com>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.14.3

sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
leaves the bridge. The bridge deletes the permanent MDB entries of a
port only after the port has left it, in br_multicast_del_port(), and
the deletes reach the driver from the switchdev deferred work.

Before this patch, sparx5_handle_port_mdb_del() then calls
br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
permanent MDB entry on one of its ports crashes the kernel:

 Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
 Workqueue: events switchdev_deferred_process_work
 pc : br_vlan_enabled+0x0/0xc

Remove all MDB entries when the last port leaves the bridge, before
hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
bridge is offloaded. Disable the CPU copy of a host group before its
PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
next group.

The flush also removes the host groups, which the bridge keeps. Have the
bridge replay its MDB when a port joins, so they are offloaded again,
and ignore replayed objects of other ports. Flush again if the first
port fails to join, as the bridge does not undo a partial replay. As
the replay calls the blocking notifier block directly, set it up before
a port can join.

Found by an internal test. Reproduced on a lan9698 EV board by deleting
a bridge with a permanent group on a single port:

  ip link add br0 type bridge
  ip link set <port> master br0
  ip link set br0 up
  ip link set <port> up
  bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
  ip link del br0

Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
Changes in v4:
- Rebase on net-next, as asked by Paolo.
- Link to v3: https://lore.kernel.org/r/20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com

Changes in v3:
- Set up the blocking notifier block before the netdevice notifier is
  registered, so a port that joins the bridge during probe does not
  replay to a NULL notifier_call.
- Rebase on net.
- Note the conflict with the sparx5 router legs in net-next, and how to
  resolve it.
- Link to v2: https://lore.kernel.org/r/20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d@microchip.com

Changes in v2:
- Replay the MDB when a port joins the bridge, so host groups are
  offloaded again when a port rejoins the bridge.
- Link to v1: https://lore.kernel.org/r/20261123-sparx5-mdb-bridge-leave-v1-1-40b50d7b7a1c@microchip.com
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 50 ++++++++++++++++++----
 1 file changed, 41 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 322806fbfe2bb..b63117d7a9805 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -184,6 +184,30 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 	return 0;
 }
 
+static void sparx5_cpu_copy_ena(struct sparx5 *spx5, u16 pgid, bool enable)
+{
+	spx5_rmw(ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA_SET(enable),
+		 ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA, spx5,
+		 ANA_AC_PGID_MISC_CFG(pgid));
+}
+
+static void sparx5_mdb_flush(struct sparx5 *sparx5)
+{
+	struct sparx5_mdb_entry *entry, *tmp;
+
+	mutex_lock(&sparx5->mdb_lock);
+	list_for_each_entry_safe(entry, tmp, &sparx5->mdb_entries, list) {
+		if (entry->cpu_copy)
+			sparx5_cpu_copy_ena(sparx5, entry->pgid_idx, false);
+		sparx5_pgid_clear(sparx5, entry->pgid_idx);
+		sparx5_mact_forget(sparx5, entry->addr, entry->vid);
+		list_del(&entry->list);
+		sparx5_pgid_free(sparx5, entry->pgid_idx);
+		kfree(entry);
+	}
+	mutex_unlock(&sparx5->mdb_lock);
+}
+
 static int sparx5_port_bridge_join(struct sparx5_port *port,
 				   struct net_device *bridge,
 				   struct netlink_ext_ack *extack)
@@ -207,7 +231,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 	set_bit(port->portno, sparx5->bridge_mask);
 
-	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
+	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
+					    &sparx5->switchdev_blocking_nb,
 					    false, extack);
 	if (err)
 		goto err_switchdev_offload;
@@ -233,6 +258,10 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 err_switchdev_offload:
 	clear_bit(port->portno, sparx5->bridge_mask);
+	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
+		sparx5_mdb_flush(sparx5);
+		sparx5->hw_bridge_dev = NULL;
+	}
 	return err;
 }
 
@@ -248,6 +277,7 @@ static void sparx5_port_bridge_leave(struct sparx5_port *port,
 	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
 		/* L3 offload has no datapath left on this bridge. */
 		sparx5_rr_bridge_legs_flush(sparx5, bridge);
+		sparx5_mdb_flush(sparx5);
 		sparx5->hw_bridge_dev = NULL;
 	}
 
@@ -553,13 +583,6 @@ static struct sparx5_mdb_entry *sparx5_mdb_get_entry(struct sparx5 *sparx5,
 	return found;
 }
 
-static void sparx5_cpu_copy_ena(struct sparx5 *spx5, u16 pgid, bool enable)
-{
-	spx5_rmw(ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA_SET(enable),
-		 ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA, spx5,
-		 ANA_AC_PGID_MISC_CFG(pgid));
-}
-
 static int sparx5_handle_port_mdb_add(struct net_device *dev,
 				      struct notifier_block *nb,
 				      const struct switchdev_obj_port_mdb *v)
@@ -574,6 +597,9 @@ static int sparx5_handle_port_mdb_add(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	/* When VLAN unaware the vlan value is not parsed and we receive vid 0.
@@ -630,6 +656,9 @@ static int sparx5_handle_port_mdb_del(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	if (!br_vlan_enabled(spx5->hw_bridge_dev))
@@ -672,6 +701,9 @@ static int sparx5_handle_port_obj_add(struct net_device *dev,
 	const struct switchdev_obj *obj = info->obj;
 	int err;
 
+	if (info->info.ctx && info->info.ctx != netdev_priv(dev))
+		return 0;
+
 	switch (obj->id) {
 	case SWITCHDEV_OBJ_ID_PORT_VLAN:
 		err = sparx5_handle_port_vlan_add(dev, nb,
@@ -774,6 +806,7 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 	int err;
 
 	s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
+	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_netdevice_notifier(&s5->netdevice_nb);
 	if (err)
 		return err;
@@ -783,7 +816,6 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 	if (err)
 		goto err_switchdev_nb;
 
-	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	if (err)
 		goto err_switchdev_blocking_nb;

---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261123-sparx5-mdb-bridge-leave-db49b15ac354

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>

