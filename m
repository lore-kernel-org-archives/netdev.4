Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125064;
	b=fOILfK7GVv+UUPvggje53/KzCCczTPUN70wSiVMkV8wCSfqpVPF6oRXY3QQCdqccu2e1
	 54LeVxmurqJVXFJ2Kbi5AK7DKniec/0gCfioFHQH7CQOFPOCWXcsGalcevIWjzi2jz6Xc
	 T87GYPQzara2Nt1VEvhgk+GkLdVogzjIavcSSztAn9r8YvwtdQoci0qdYrhPCKkwhZBhh
	 HR8xSb9LySsMDSNy82CH0n0sEZHVBsbPsqqg0PnKA8TGWPoWbDFvDfOU/+eXqG1rtB4n5
	 VYuJrysXlQI2Fd5NnAkELDAqso8S9D77g4h/9NmtXsBeuDaYJDxXu18VnzPOVuKK7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125064;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=mP0rnkORM5fR8LBbK09FrP8ICl8S5p756UEBIh6BkGw=;
	b=Jp4oJvKx8XPMLDPZ9naqw7IgfgeRWy4dHcvCDXhIHMysk4FDDHi/ItWG5ascth1tbWjO
	 C/vAbqbcjLBgU47CzFasZzM1m9epOT7YdUb79kbBn/jjWOLXrTqKfF9wPpBAth26+bA3Y
	 RJcEMs2GFV8kuOEWgL53THvSc/JJYgHEE7HNJipUXagLEy8aGDFjeEE2M8Q+5QnfvU9Uq
	 wpcFI1oENgOYFKaNqrsyQ4QLGGtT+h4Ky7fCrJgrduzZ59Gka1y/mArDrmTLtnckIqOpj
	 auwXfXySrK4Qr5w3ITXy+HYQzqszk/UoMKxbA5JtZW++bk5eShODlAk124okTAiO64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=a8FwSF0j;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61407606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 11:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61407606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=a8FwSF0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796125063; x=1827661063;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=Yh2rRsZUpvHWpBBtO43e58s0OdItR+ptxss0uNbjdMM=;
  b=a8FwSF0jaWTCBqVNPOEQL3ljh0mHoCQNdFfpoJT5M3FpLLswSngJ7/0h
   nx8aAgwcqx6olrs02Z//iBse+kWVgMYQmDUHHTzka3dUE2eHev7zSMiAe
   gpc0nCGyMwCMsoCOfMdjHrxoIw6IRBSitnT8FZAF/FQ76hcE1468n5+3y
   7DCFYHGSPUtEWQT5IrTtfi6QDBbQKdRiwtVQ61EF+9NTk+uhvelAeD0xP
   SpvYv4mPHcFf9DlbNqom6SnYHzCksmfMHm/YVDvyWsune9V4frXstQY+/
   CiZi9lIs6A8dyDojT3qsPZQRjEX16WvkUbUjHBSmlXdCH7CoD9tewrd3d
   A==;
X-CSE-ConnectionGUID: udXkbqc+Q2OFhSHjC2DFTg==
X-CSE-MsgGUID: bdVKdRFSR/esraAiOx395Q==
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="67504302"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 01 Dec 2026 04:37:42 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 1 Dec 2026 04:37:41 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 1 Dec 2026 04:37:38 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Tue, 1 Dec 2026 12:37:32 +0100
Subject: [PATCH net v2] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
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
Message-ID: <20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d@microchip.com>
X-B4-Tracking: v=1; b=H4sIAHuxDmsC/4WNSw6CMBCGr0Jm7RhaqERX3MOw6GOUSYSSKWkwh
 LvbcAGX/+v7d0gkTAke1Q5CmRPHuQh9qcCPdn4TcigadK1vSukG02JlMzgFh044lMKHbCYMrr0
 7ZaxvTAtlvQi9eDvJT5hphaGYI6c1yvd8y+qM/oKzQoVt7UwdOtdZ5fuJvUQ/8nL1cYLhOI4fv
 188f8cAAAA=
X-Change-ID: 20261123-sparx5-mdb-bridge-leave-db49b15ac354
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>, "Casper
 Andersson" <casper.casan@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	"Haoxiang Li" <haoxiang_li2024@163.com>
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
port fails to join, as the bridge does not undo a partial replay.

Found by an internal test. Reproduced on a lan9698 EV board, without
kernel modifications, by deleting a bridge with a permanent group on a
single port:

  ip link add br0 type bridge
  ip link set <port> master br0
  ip link set br0 up
  ip link set <port> up
  bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
  ip link del br0

The fix was tested against that reproducer on the same board.

Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
Changes in v2:
- Replay the MDB when a port joins the bridge, so host groups are
  offloaded again when a port rejoins the bridge.
- Link to v1: https://lore.kernel.org/r/20261123-sparx5-mdb-bridge-leave-v1-1-40b50d7b7a1c@microchip.com
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 51 ++++++++++++++++++----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index dac4dd833127a..e52e6a7fbe64e 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -172,6 +172,30 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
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
@@ -193,7 +217,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 	set_bit(port->portno, sparx5->bridge_mask);
 
-	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
+	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
+					    &sparx5->switchdev_blocking_nb,
 					    false, extack);
 	if (err)
 		goto err_switchdev_offload;
@@ -215,6 +240,10 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 err_switchdev_offload:
 	clear_bit(port->portno, sparx5->bridge_mask);
+	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
+		sparx5_mdb_flush(sparx5);
+		sparx5->hw_bridge_dev = NULL;
+	}
 	return err;
 }
 
@@ -227,8 +256,10 @@ static void sparx5_port_bridge_leave(struct sparx5_port *port,
 	switchdev_bridge_port_unoffload(port->ndev, NULL, NULL, NULL);
 
 	clear_bit(port->portno, sparx5->bridge_mask);
-	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS))
+	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
+		sparx5_mdb_flush(sparx5);
 		sparx5->hw_bridge_dev = NULL;
+	}
 
 	/* Clear bridge vlan settings before updating the port settings */
 	port->vlan_aware = 0;
@@ -528,13 +559,6 @@ static struct sparx5_mdb_entry *sparx5_mdb_get_entry(struct sparx5 *sparx5,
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
@@ -549,6 +573,9 @@ static int sparx5_handle_port_mdb_add(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	/* When VLAN unaware the vlan value is not parsed and we receive vid 0.
@@ -605,6 +632,9 @@ static int sparx5_handle_port_mdb_del(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	if (!br_vlan_enabled(spx5->hw_bridge_dev))
@@ -647,6 +677,9 @@ static int sparx5_handle_port_obj_add(struct net_device *dev,
 	const struct switchdev_obj *obj = info->obj;
 	int err;
 
+	if (info->info.ctx && info->info.ctx != netdev_priv(dev))
+		return 0;
+
 	switch (obj->id) {
 	case SWITCHDEV_OBJ_ID_PORT_VLAN:
 		err = sparx5_handle_port_vlan_add(dev, nb,

---
base-commit: d73525e6950b982fb67c74a1a64163529305a003
change-id: 20261123-sparx5-mdb-bridge-leave-db49b15ac354

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>

