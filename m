Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654678;
	b=w/t1K6KrCY8zu5wsHtcEPwOGuUDPE4OgTPGkscXGjhhTOpad8rIkWpwfUyTLHzCNDUgd
	 FqxHdbOs5YSPsDnt7955NzuGiZu6VjZ0W16uiAayaMelXk4Mf5NhvE6y7nDHPRqXrTRkT
	 WgGXQPdzK98TQbLt06ptQafGvmlpw7BQFNg45SA9HejF8GWg6lHZTHrazW8+IIz4zn1s6
	 CNOSI/OL5s1Xyc8FKWdqAP8gRvAtr+KCqtBOF7gtsMPL48CZh6jukFdLpyedfT1sGWUpX
	 vgG8SlBAj7L+SibhcCe5koEjMMi+E8fSMjAtK6/D50/D1vtD4LHA970fiDEAVO22vRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUt6ceRRomN/vaPJEYH//lD7V29PqX7gHfo+NkkkEbY=;
	b=NfhtDQrS+hksaIPJGvIU6dB08PF5VaHs390ndbyKMIg/wXnVTZcTcjQD9F5/ngJ8/r/4
	 v2tk3wlN3filhnDxUjIQObFBi9eDUcjIwol6XyPVmEOoY5dS3sfHq55AydIHFW19fGVbW
	 vuqlVMLODSZG8jUr2uJdTmbw0pvXuXKc9rWrUR4+X4XxyHvo8dwVlb7kIXiBFLpT/oNID
	 ybV+BaksrwaKpYoK/Efg0TxMITkb9D9Nw9kKLF2v6QrH6ldBZQnBkjT+CXHTh6llE5zIK
	 xZMQ23kIBJ6WkKIktvURbYIrUpnxUqLUzF/E3RJycyTuXDUGMA2zRBC4JkjaMdAqo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ArQUQoXY;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23602606A33A
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23602606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ArQUQoXY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797654678; x=1829190678;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+g3u1r4G/PcdXmXFOYzFKdC9s8sGQfmEQFpL7FrBM90=;
  b=ArQUQoXYBXLZI15HBUYEjNWFRFAG3cOtxTx26hMaDX6efFDitDPnVpJ0
   nYn/6utAl9/bkYvzUbRKEAvDT+mJtgW/tayBpdAuxQfajsAmCA4Sccea1
   DTDr0WbldWxkmijEuAumdi6M9mh2/JvO4v9h8bVuG2nTompjC4+xL8dWq
   wWVPxdDzYEDmUjufvm2bOZv0YINx47Zwu+AB9Ow+P8FHG4yhNJvw3tkV1
   mKEomc5Zf8GXBxeAglfpk/b0cWgEszh24NIlgEh9zs19Kusqla7VazZdH
   Ztj8FEuy3EwQFy+WKFw4//P5G727g+kSGx+G35IjKCdLdwIxl8HuQ61ux
   g==;
X-CSE-ConnectionGUID: rby57cn5Sd+YqoJ4wTVmwg==
X-CSE-MsgGUID: 30pn44+sTCaUQj3WqoPVBg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="194421"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="194421"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:31:18 -0800
X-CSE-ConnectionGUID: oo0hhGDcQ3OTXltAwe0kaQ==
X-CSE-MsgGUID: H7s5n8AhTEuFTv2uiO9Ddw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17909374"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 20:31:15 -0800
Received: from pkitszel-desk.intel.com (unknown [10.245.244.250])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 2C07D3587;
	Sat, 19 Dec 2026 04:31:13 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net-next v2 2/2] ice: don't block on locks in ice_tear_down_devlink_rate_tree()
Date: Sat, 19 Dec 2026 05:23:02 +0100
Message-ID: <20261219043108.70389-3-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261219043108.70389-1-przemyslaw.kitszel@intel.com>
References: <20261219043108.70389-1-przemyslaw.kitszel@intel.com>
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

ice_tear_down_devlink_rate_tree() is called with RTNL held (dcbnl, mqprio),
and then blocks on the PF devlink lock and pf->vfs.table_lock, both of which
are taken the other way around elsewhere:
 - ice_start_vfs() and ice_free_vfs() hold table_lock and call
   ice_eswitch_{attach,detach}_vf(), which take the PF devlink lock and
   register/unregister representor netdevs (so RTNL).
 - ice_probe() holds the devlink lock across ice_load(), which registers
   the netdev (so RTNL).

Lockdep reports a possible ABBA deadlock:

        CPU0                    CPU1
        ----                    ----
   lock(&pf->vfs.table_lock);
                                lock(&devlink->lock_key);
                                lock(&pf->vfs.table_lock);
   lock(&devlink->lock_key);

Swapping the two locks would only fix this particular pair, as the RTNL
inversion would remain. Instead, only try both locks, table_lock first, as
the VF paths take them, and fail with -EAGAIN when either is contended,
unlike the -EBUSY of an enabled custom Tx scheduler. Keep both until the
end, for a single unlock path.

Return early, without taking any lock, when no tree is exported. Track
that with a flag, written under both RTNL and the devlink lock, so it is
stable under RTNL. Take RTNL for the export, so it is ordered against
enabling DCB, which tears the tree down first. This way DCB configuration
fails on contention only when there is a tree to tear down. It also covers
ice_pf_dcb_cfg() with locked == false, called from probe or devlink reload,
where the devlink lock is already held and RTNL is not. There, the old
code hung on that lock whenever the FW LLDP agent had negotiated more
than one TC.

Propagate the error to dcbnl ops. For that, stop ice_dcbnl_setapp() from
folding all errors into ICE_DCB_NO_HW_CHG. ice_dcbnl_setapp() updates the
app list, and may switch the FW to DSCP mode, before it calls
ice_pf_dcb_cfg(). To fail before any change in the usual case, move the
custom Tx scheduler check and the teardown into a helper, and call it from
ice_dcbnl_setapp() first; the teardown in ice_pf_dcb_cfg() then has nothing
left to do.
ice_dcbnl_delapp() does not add TCs, so it has no tree to tear down.
mqprio is rejected in switchdev mode, so it never has a tree to tear down.

dcbnl passes the errno to userspace as a u8 status, and
ice_dcbnl_cee_set_all() can't report it at all, so log the -EAGAIN too.

DCB init, called when the FW LLDP agent is turned on via ethtool priv
flags, ignores ice_pf_dcb_cfg() failures. Tear the tree down before
starting the agent instead, and fail the ethtool op on contention. Keep
the tree when the custom Tx scheduler is enabled: DCB can't be configured
then anyway, and the teardown would drop only the devlink objects, not
the scheduler nodes they control.

Found during development, reproducer:
  PF=ens801f7np7
  BDF=$(basename $(readlink /sys/class/net/$PF/device))
  ethtool --set-priv-flags $PF fw-lldp-agent off
  devlink dev eswitch set pci/$BDF mode switchdev
  echo 2 > /sys/class/net/$PF/device/sriov_numvfs
  dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:50 1:50 prio-tc all:0 4:1

Fixes: fff292b47ac1 ("ice: add VF representors one by one")
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v2:
 * track the exported tree with a flag instead of looking for rate_node
   pointers in the Tx scheduler tree, which misses a tree left behind by
   a reset (Willem)
 * take RTNL for the export, so a new representor can't export a tree
   right after DCB got enabled (Willem)
 * tear the tree down before starting the FW LLDP agent, DCB init
   ignores the error; fail the ethtool op on contention (me)
 * log the -EAGAIN, dcbnl reports it poorly or not at all (me)
 * don't propagate the error from mqprio, it is rejected in switchdev (me)
---
 .../net/ethernet/intel/ice/devlink/devlink.h  |  2 +-
 drivers/net/ethernet/intel/ice/ice.h          |  2 ++
 drivers/net/ethernet/intel/ice/ice_dcb_lib.h  |  1 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 25 ++++++++++++---
 drivers/net/ethernet/intel/ice/ice_dcb_lib.c  | 32 ++++++++++++++++---
 drivers/net/ethernet/intel/ice/ice_dcb_nl.c   | 18 ++++++++++-
 drivers/net/ethernet/intel/ice/ice_eswitch.c  |  3 ++
 drivers/net/ethernet/intel/ice/ice_ethtool.c  |  8 +++++
 drivers/net/ethernet/intel/ice/ice_repr.c     |  6 +++-
 9 files changed, 84 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.h b/drivers/net/ethernet/intel/ice/devlink/devlink.h
index 62af38d11fd9..66a3b14489df 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.h
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.h
@@ -20,7 +20,7 @@ void ice_devlink_init_regions(struct ice_pf *pf);
 void ice_devlink_destroy_regions(struct ice_pf *pf);
 
 int ice_devlink_rate_init_tx_topology(struct devlink *devlink, struct ice_vsi *vsi);
-void ice_tear_down_devlink_rate_tree(struct ice_pf *pf);
+int ice_tear_down_devlink_rate_tree(struct ice_pf *pf);
 void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi);
 
 #endif /* _ICE_DEVLINK_H_ */
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c0..e2bf36f53ff6 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -539,6 +539,8 @@ struct ice_eswitch {
 	struct ice_esw_br_offloads *br_offloads;
 	struct xarray reprs;
 	bool is_running;
+	/* written under both RTNL and the devlink lock */
+	bool rate_tree_exported;
 };
 
 struct ice_agg_node {
diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_lib.h b/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
index da9ba814b4e8..dd00cb459212 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
+++ b/drivers/net/ethernet/intel/ice/ice_dcb_lib.h
@@ -20,6 +20,7 @@ u8 ice_dcb_get_num_tc(struct ice_dcbx_cfg *dcbcfg);
 void ice_vsi_set_dcb_tc_cfg(struct ice_vsi *vsi);
 bool ice_is_pfc_causing_hung_q(struct ice_pf *pf, unsigned int txqueue);
 u8 ice_dcb_get_tc(struct ice_vsi *vsi, int queue_index);
+int ice_dcb_prep_multi_tc(struct ice_pf *pf);
 int
 ice_pf_dcb_cfg(struct ice_pf *pf, struct ice_dcbx_cfg *new_cfg, bool locked);
 int ice_dcb_bwchk(struct ice_pf *pf, struct ice_dcbx_cfg *dcbcfg);
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index ce411730ee8f..ad905a55f676 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -688,26 +688,41 @@ static int ice_devlink_tx_sched_layers_validate(struct devlink *devlink, u32 id,
  * @pf: pf struct
  *
  * This function tears down tree exported during VF's creation.
+ *
+ * Return: 0 on success or when no tree is exported, -EAGAIN if a lock could
+ * not be taken.
  */
-void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
+int ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
 {
 	struct devlink *devlink;
 	struct ice_vf *vf;
 	unsigned int bkt;
 
+	if (!pf->eswitch.rate_tree_exported)
+		return 0;
+
+	ASSERT_RTNL();
+
 	devlink = priv_to_devlink(pf);
 
-	devl_lock(devlink);
-	mutex_lock(&pf->vfs.table_lock);
+	/* Both locks are taken before RTNL elsewhere, so only try them here */
+	if (!mutex_trylock(&pf->vfs.table_lock))
+		return -EAGAIN;
+	if (!devl_trylock(devlink)) {
+		mutex_unlock(&pf->vfs.table_lock);
+		return -EAGAIN;
+	}
 	ice_for_each_vf(pf, bkt, vf) {
 		if (vf->devlink_port.devlink_rate)
 			devl_rate_leaf_destroy(&vf->devlink_port);
 	}
-	mutex_unlock(&pf->vfs.table_lock);
-
 	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
 	devl_rate_nodes_destroy(devlink);
+	pf->eswitch.rate_tree_exported = false;
 	devl_unlock(devlink);
+	mutex_unlock(&pf->vfs.table_lock);
+
+	return 0;
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_lib.c b/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
index 0bc6dd375687..4703b92209c5 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_dcb_lib.c
@@ -341,6 +341,28 @@ int ice_dcb_bwchk(struct ice_pf *pf, struct ice_dcbx_cfg *dcbcfg)
 	return 0;
 }
 
+/**
+ * ice_dcb_prep_multi_tc - prepare the Tx scheduler for more than one TC
+ * @pf: pointer to the PF struct
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int ice_dcb_prep_multi_tc(struct ice_pf *pf)
+{
+	int err;
+
+	if (pf->hw.port_info->is_custom_tx_enabled) {
+		dev_err(ice_pf_to_dev(pf), "Custom Tx scheduler feature enabled, can't configure DCB\n");
+		return -EBUSY;
+	}
+
+	err = ice_tear_down_devlink_rate_tree(pf);
+	if (err)
+		dev_err(ice_pf_to_dev(pf), "devlink-rate tree in use, can't configure DCB, try again\n");
+
+	return err;
+}
+
 /**
  * ice_pf_dcb_cfg - Apply new DCB configuration
  * @pf: pointer to the PF struct
@@ -364,12 +386,12 @@ int ice_pf_dcb_cfg(struct ice_pf *pf, struct ice_dcbx_cfg *new_cfg, bool locked)
 
 	/* Enable DCB tagging only when more than one TC */
 	if (ice_dcb_get_num_tc(new_cfg) > 1) {
+		int err;
+
 		dev_dbg(dev, "DCB tagging enabled (num TC > 1)\n");
-		if (pf->hw.port_info->is_custom_tx_enabled) {
-			dev_err(dev, "Custom Tx scheduler feature enabled, can't configure DCB\n");
-			return -EBUSY;
-		}
-		ice_tear_down_devlink_rate_tree(pf);
+		err = ice_dcb_prep_multi_tc(pf);
+		if (err)
+			return err;
 
 		set_bit(ICE_FLAG_DCB_ENA, pf->flags);
 	} else {
diff --git a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
index bb5cc0a2ba69..c0e4a55beecf 100644
--- a/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
+++ b/drivers/net/ethernet/intel/ice/ice_dcb_nl.c
@@ -735,6 +735,7 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
 	struct ice_pf *pf = ice_netdev_to_pf(netdev);
 	struct ice_dcb_app_priority_table new_app;
 	struct ice_dcbx_cfg *old_cfg, *new_cfg;
+	int tc_to_prep;
 	u8 max_tc;
 	int ret;
 
@@ -792,6 +793,21 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
 		goto setapp_out;
 	}
 
+	/* fail before any HW change; DSCP mode enables max_tc TCs */
+	if (old_cfg->pfc_mode == ICE_QOS_MODE_VLAN)
+		tc_to_prep = max_tc;
+	else
+		tc_to_prep = ice_dcb_get_num_tc(new_cfg);
+
+	if (tc_to_prep > 1) {
+		ret = ice_dcb_prep_multi_tc(pf);
+		if (ret) {
+			clear_bit(app->protocol, new_cfg->dscp_mapped);
+			dcb_ieee_delapp(netdev, app);
+			goto setapp_out;
+		}
+	}
+
 	new_app.selector = app->selector;
 	new_app.prot_id = app->protocol;
 	new_app.priority = app->priority;
@@ -849,7 +865,7 @@ static int ice_dcbnl_setapp(struct net_device *netdev, struct dcb_app *app)
 	/* return of zero indicates new cfg applied */
 	if (ret == ICE_DCB_HW_CHG_RST)
 		ice_dcbnl_devreset(netdev);
-	else
+	else if (ret > 0)
 		ret = ICE_DCB_NO_HW_CHG;
 
 setapp_out:
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
index 6e7bba473898..4cb6cc870262 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
@@ -568,8 +568,11 @@ static void ice_eswitch_detach(struct ice_pf *pf, struct ice_repr *repr)
 		/* since all port representors are destroyed, there is
 		 * no point in keeping the nodes
 		 */
+		rtnl_lock();
 		ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
 		devl_rate_nodes_destroy(devlink);
+		pf->eswitch.rate_tree_exported = false;
+		rtnl_unlock();
 	} else {
 		ice_eswitch_start_reprs(pf);
 	}
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index 8f13b7607c9f..553428fc0e9c 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -9,6 +9,7 @@
 #include "ice_fltr.h"
 #include "ice_lib.h"
 #include "ice_dcb_lib.h"
+#include "devlink/devlink.h"
 #include <net/dcbnl.h>
 #include <net/libeth/rx.h>
 
@@ -1808,6 +1809,13 @@ static int ice_set_priv_flags(struct net_device *netdev, u32 flags)
 				goto ethtool_exit;
 			}
 
+			if (!pf->hw.port_info->is_custom_tx_enabled)
+				ret = ice_tear_down_devlink_rate_tree(pf);
+			if (ret) {
+				clear_bit(ICE_FLAG_FW_LLDP_AGENT, pf->flags);
+				goto ethtool_exit;
+			}
+
 			/* Remove rule to direct LLDP packets to default VSI.
 			 * The FW LLDP engine will now be consuming them.
 			 */
diff --git a/drivers/net/ethernet/intel/ice/ice_repr.c b/drivers/net/ethernet/intel/ice/ice_repr.c
index 096566c697f4..275c089de01e 100644
--- a/drivers/net/ethernet/intel/ice/ice_repr.c
+++ b/drivers/net/ethernet/intel/ice/ice_repr.c
@@ -352,12 +352,16 @@ static void ice_repr_rem_sf(struct ice_repr *repr)
 
 static void ice_repr_set_tx_topology(struct ice_pf *pf, struct devlink *devlink)
 {
+	rtnl_lock();
 	/* only export if ADQ and DCB disabled and eswitch enabled*/
 	if (ice_is_adq_active(pf) || ice_is_dcb_active(pf) ||
 	    !ice_is_switchdev_running(pf))
-		return;
+		goto unlock;
 
 	ice_devlink_rate_init_tx_topology(devlink, ice_get_main_vsi(pf));
+	pf->eswitch.rate_tree_exported = true;
+unlock:
+	rtnl_unlock();
 }
 
 /**
-- 
2.51.1

