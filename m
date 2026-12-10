Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907947;
	b=db+WspFn59fTfAwk7QttKv4dN9yZArISZ1PGfhb+t9yUzBfyErU7yx9q/TK93f1Cy84h
	 h+TaNMgP4brr89Tpja/mZfhf4/OByrKk+Pldiwsdtrwj+U7HejbRjgdu/xBTi0oG4Suh5
	 UcbBxs9Fv4hkKIDZAM8LorikTf9AeaGjgtcUOUtNjAwm1pKl5GQc+VUWYdLopVTiY0ik7
	 n3bXtJAv4JPeKfdrBPkVpnPD3eRoJrjOF0XBgs0dlsVFFaiROiX/UhtAgelNFz4xXzaW7
	 xLeSGfYCfu7ACDECvNvgmoT4Tqw4zk6FXAhXJv+nW+EobMHbT4n8BRlcMx6BVi2oABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=P+GAFC1s09NhLzra/oJQExHwYQPgiVTf74wczNzoGgU=;
	b=ppVYFxYChEnXEGVjhWrr1oux94Ug5Km8GW7qarm01H4JeNbWptjz+jtZTJH7cYfG2zQY
	 toe54MGiBiA0nrYamsMMhhDC5F11LjeQXbr6ScMu0/C3ts10o8TVFtRyZuMB1LaAri9dA
	 66s1rdi5KhATIpFGOLUvE53SIo96CS5NnUh/1k/zZOt297WykZsXbW3ttJk7g1sfcCQWF
	 Ryqe2YlxyZLlVmKN8VblXgFQfR2pBcaijNq4zzOHDsqmIjEQe5wJlVGzS9Spd8CNr7vQe
	 bCZa66ymWfEQqOY5nXWRGcz4vSiklLPeo4zMhvRufxmvnu9YoYfyRxNLv+ihcu2hE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HruywfPv;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C5C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HruywfPv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796907946; x=1828443946;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=P+GAFC1s09NhLzra/oJQExHwYQPgiVTf74wczNzoGgU=;
  b=HruywfPveJ1wGiWH9vL8D/QO2wD1fl1Cb/uSuRlcZmSBoV3rMRlqP6kw
   J4PGfET63YQSdCzsZvtHHOX9i7HLlP5B/FNne2SVjphyBgJrxpQTPM/8m
   9FybIseDDdVcWkEQuC/CRp5ZCyfmY0VouP6issUxCBJ+9MDidyVeH2B3g
   Q8cRZuyL3sOCitluvTfxFml/LRpTNhNOIGChgOEzueTWI3VtZhnldxd4Z
   l/vo7a+OW+ib0+vzOdpKo+HrnYaT5H/EkJdOgEJqpw3KMNwnGQgcdQDbb
   nV3Y5nV10ZYZYJdEc1OHomWS8rktz2KJ0AaNRVgOP3Czhb53KfVi6FQsQ
   w==;
X-CSE-ConnectionGUID: G933BXX0SjGAvcEugsryLA==
X-CSE-MsgGUID: IUgw6LknRIGeCeBBBri9rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5888770"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5888770"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:05:46 -0800
X-CSE-ConnectionGUID: 2pUBofVoQ7KisqGf31ri8Q==
X-CSE-MsgGUID: IJfzSaZsQFm3AxjY7BeQSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7069250"
Received: from os-delivery.igk.intel.com ([10.123.220.24])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:05:45 -0800
From: Karen Ostrowska <karen.ostrowska@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Subject: [PATCH iwl-net v2] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 14:05:36 +0100
Message-ID: <20261210130536.1319661-1-karen.ostrowska@intel.com>
X-Mailer: git-send-email 2.50.1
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

The Rx LLDP rule added via the LLDP filter control AQ command (used when
the generic filter cannot be added) is not part of the switch filter
replay, so it is lost on any reset handled by ice_rebuild(). Until the
driver is reloaded, LLDP frames are no longer delivered to the host (SW
DCBX, host LLDP agents), and removing the rule on driver unload or when
the FW LLDP agent is enabled fails:

  ice 0000:b1:00.0: Failed to remove Rx LLDP rule on VSI 12 error: -5

ICE_FLAG_LLDP_AQ_FLTR cannot tell whether a VSI has such a rule, as it
is PF-wide and may be set by a VF VSI. Track it per VSI instead, use it
to pick the removal method, and re-add the rule on the PF VSI after it
is rebuilt, under RTNL as the DCB rebuild does. VF VSIs need no restore
after a PF reset: their rule follows the VF's LLDP MAC filters, which are
re-added by the VF, so only clear their bit. A single VF reset keeps the
HW VSI and the rule, so remove the rule there before the VF re-adds it.

The bit is only changed when the AQ command succeeds, so a failed delete
on a VF VSI is retried on the next VF reset. On the PF VSI the bit is
cleared after a reset, which drops the rule, and set again only if the
rule is re-added; this is skipped while the FW LLDP agent is running.
The bit is also cleared after the PF reset done on devlink reinit. On
VF VSIs it is only changed under the VF's cfg_lock.

Tested on an E810-C for SFP [8086:1593], NVM 5.01.

Fixes: 34295a3696fb ("ice: implement new LLDP filter command")
Signed-off-by: Karen Ostrowska <karen.ostrowska@intel.com>
---
v2:
- keep a single Fixes tag (Przemek)
- drop code comments, the commit message covers them (Przemek)
- mention the tested hardware

 drivers/net/ethernet/intel/ice/devlink/devlink.c |  1 +
 drivers/net/ethernet/intel/ice/ice.h             |  1 +
 drivers/net/ethernet/intel/ice/ice_lib.c         | 14 +++++++++++---
 drivers/net/ethernet/intel/ice/ice_main.c        |  6 ++++++
 drivers/net/ethernet/intel/ice/ice_vf_lib.c      |  5 +++++
 5 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 72d8d1e5ed09..1676d50c2608 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -462,6 +462,7 @@ static void ice_devlink_reinit_down(struct ice_pf *pf)
 	ice_deinit_pf(pf);
 	ice_deinit_hw(&pf->hw);
 	ice_deinit_dev(pf);
+	clear_bit(ICE_VSI_RX_LLDP_AQ, ice_get_main_vsi(pf)->state);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index ac52437dd55e..7a9031054d65 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -322,6 +322,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_RX_LLDP_AQ,
 	ICE_VSI_STATE_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 024d93c64aa9..1240f3af40bd 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -2176,7 +2176,14 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool tx, bool create)
 		status = eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_TX,
 				  ICE_DROP_PACKET);
 	} else {
-		if (!test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags)) {
+		bool use_aq;
+
+		if (create)
+			use_aq = test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
+		else
+			use_aq = test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
+		if (!use_aq) {
 			status = eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_RX,
 					  ICE_FWD_TO_VSI);
 			if (!status || !create)
@@ -2188,9 +2195,10 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool tx, bool create)
 		}
 
 		status = ice_lldp_fltr_add_remove(&pf->hw, vsi, create);
-		if (!status)
+		if (!status) {
 			set_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
-
+			assign_bit(ICE_VSI_RX_LLDP_AQ, vsi->state, create);
+		}
 	}
 
 report:
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 154d24bbf850..6c6b66820a7d 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7789,6 +7789,12 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_vsi_rebuild;
 	}
 
+	rtnl_lock();
+	if (vsi && test_and_clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state) &&
+	    !test_bit(ICE_FLAG_FW_LLDP_AGENT, pf->flags))
+		ice_vsi_cfg_sw_lldp(vsi, false, true);
+	rtnl_unlock();
+
 	if (reset_type == ICE_RESET_PFR) {
 		err = ice_rebuild_channels(pf);
 		if (err) {
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index b91eec0adf51..ca692e90a8c4 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -268,6 +268,9 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
 
 	vsi->flags = ICE_VSI_FLAG_NO_INIT;
 
+	if (test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state))
+		ice_vsi_cfg_sw_lldp(vsi, false, false);
+
 	ice_vsi_decfg(vsi);
 	ice_fltr_remove_all(vsi);
 
@@ -299,6 +302,8 @@ static int ice_vf_rebuild_vsi(struct ice_vf *vf)
 	if (WARN_ON(!vsi))
 		return -EINVAL;
 
+	clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
 	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {
 		dev_err(ice_pf_to_dev(pf), "failed to rebuild VF %d VSI\n",
 			vf->vf_id);

base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.50.1

