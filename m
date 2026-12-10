Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897713;
	b=tuBCAwyclMj8Rxi0iLiZixi+8qYE1A9jO5L5zaT4fME+JyHes5YONJyjXjJWypM/BMeN
	 VPpbpbK5mWPTw11mbdKvfUyqtwm1R/1iblqI146YCEBm4oCxQ9UZBVbhSGRT1HJJGPDiD
	 7u7+bOZ3mTZ1cPPqUF41d/hApTf0lEoBuWLUBkDJd6A5+j+f15ZibyBxrrpAPxrTvE7+6
	 21cFnZEU2FoE5Y4bEI/x8CB0dPV7Y0cqMEBDWWpjtKS/pi7ZX643S3lO7g3Qsz72skoQ4
	 xApP6z4TCt52BQHP05VYbgmOCv2DBsg5ndXJWh14Qi2ixeiggjpygnYRmmsCwaWaFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897713;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9RTUeBa5KgaJzKiOULP00pRJsMa0vWBCt1LOPUWLjsk=;
	b=eiYSlMpegfCssX2fBnir4rMlaIcJYnWF1x3p45Vvl+ZfeQsuoJBMDzQwnnw4lZMi5REy
	 2JUBJfhgyvDzMzn9eVmG4hUHT8Pux9Vx3+59Dz4aFm8HY43X0juDhdrenYOAUGhank3g1
	 fD/+pODxOLSNgvMZatRAA6hi5yiAxhq5u/5V9oCVTh/6XRxVhc+3QXJmN+r+v24JkkhUm
	 Q875MP7iupHkM3r3W8rkXsagkMJdQeHwCrSz8F97oHLTiev5qEzk+nmKjArAE7x4uzchj
	 DwgcdFsyHx/b4NEHEmyrzB0z1MPCqBgculELv+1hMG7oJJeKDlhzvJA/n5hqz1SHPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NTu2WLuN;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9814D606A697
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9814D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NTu2WLuN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796897711; x=1828433711;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=9RTUeBa5KgaJzKiOULP00pRJsMa0vWBCt1LOPUWLjsk=;
  b=NTu2WLuN2PbIE7C/8Q4Gn3MJYhEsVYCzCtnSa1t3555rbgUtEgC4mbaY
   uaTarHDk8q961RJTEk4JJSZC5LqmaKhqi44z6TaKOvkhLVw0qQIiPr27c
   HOZEivQGLVHvdJ4CevDJZjwU3Gl2AalUcSZb53ZRqn4dsK7QfgPMiIghU
   K6EIa8pi6Jr8h8eGKFIA8COnddQoK2736s6MYjQpyRMOwDcj5JiOUPzKn
   yoTl9gp1b0wpM1BQ0Cu4J8ely85gdcsVJXOE6xkaZ2xMuP+lV/pTh8q4f
   xTkzvn7HjY8oJKpPqFEH6980kyjajII4FPcUwUPEQdQYeZ7qrbUOFCLpx
   Q==;
X-CSE-ConnectionGUID: d5Wb3IKoQmW1kIKNrIBdxQ==
X-CSE-MsgGUID: 5aWe1IKrTIK4pOdZz6++Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5799491"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5799491"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:15:10 -0800
X-CSE-ConnectionGUID: 3zdU8QspRYi2XUbQ6ISHMQ==
X-CSE-MsgGUID: EEVWW9JnQ1uwdyOFbyg0CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15571658"
Received: from os-delivery.igk.intel.com ([10.123.220.24])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:15:08 -0800
From: Karen Ostrowska <karen.ostrowska@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Subject: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 11:15:00 +0100
Message-ID: <20261210101501.1314320-1-karen.ostrowska@intel.com>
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

Fixes: 34295a3696fb ("ice: implement new LLDP filter command")
Fixes: 4d5a1c4e6d49 ("ice: do not add LLDP-specific filter if not necessary")
Signed-off-by: Karen Ostrowska <karen.ostrowska@intel.com>
---
 drivers/net/ethernet/intel/ice/devlink/devlink.c |  2 ++
 drivers/net/ethernet/intel/ice/ice.h             |  1 +
 drivers/net/ethernet/intel/ice/ice_lib.c         | 14 +++++++++++---
 drivers/net/ethernet/intel/ice/ice_main.c        |  7 +++++++
 drivers/net/ethernet/intel/ice/ice_vf_lib.c      |  7 +++++++
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 72d8d1e5ed09..bbf8acb47a41 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -462,6 +462,8 @@ static void ice_devlink_reinit_down(struct ice_pf *pf)
 	ice_deinit_pf(pf);
 	ice_deinit_hw(&pf->hw);
 	ice_deinit_dev(pf);
+	/* The PFR in ice_deinit_dev() dropped the AQ-based Rx LLDP rule */
+	clear_bit(ICE_VSI_RX_LLDP_AQ, ice_get_main_vsi(pf)->state);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index ac52437dd55e..cc5c52e7a744 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -322,6 +322,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_RX_LLDP_AQ,		/* Rx LLDP rule installed via AQ */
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
index 154d24bbf850..73f2cc912505 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7789,6 +7789,13 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_vsi_rebuild;
 	}
 
+	/* The AQ-based Rx LLDP rule is not covered by switch filter replay */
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
index b91eec0adf51..2be3a38d89fb 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -268,6 +268,10 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
 
 	vsi->flags = ICE_VSI_FLAG_NO_INIT;
 
+	/* The HW VSI is kept, and with it the AQ-based Rx LLDP rule */
+	if (test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state))
+		ice_vsi_cfg_sw_lldp(vsi, false, false);
+
 	ice_vsi_decfg(vsi);
 	ice_fltr_remove_all(vsi);
 
@@ -299,6 +303,9 @@ static int ice_vf_rebuild_vsi(struct ice_vf *vf)
 	if (WARN_ON(!vsi))
 		return -EINVAL;
 
+	/* The PF reset dropped the AQ-based Rx LLDP rule */
+	clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
 	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {
 		dev_err(ice_pf_to_dev(pf), "failed to rebuild VF %d VSI\n",
 			vf->vf_id);

base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.50.1

