Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028722;
	b=kHyunrayxq7mZNTi6NOMJy4NPQ4jU6jzRkCQg3CNFNEqieAKdjr1dN2h8i/I0qlCerh+
	 rnnJpc1MqSuq4hZXemjKhA6GiNwwEYGVb32+gcbJEf0W1EJUfhzGcKy5vvnplGQblZuZd
	 x+BGuW++svyaRE79dJ+mvOxBATfkneN7vCd24VNmP/7O6DPJSkBOiiWZDTCoSbfGDqFIB
	 /SJM5Aq4n+aGqZu6s0DgAOISv035qew6oZg+Mt66b3yiwcvA3PTWz8E82SwKJHcez+AGQ
	 MnFVS4dvfrJroaWATIXD7HwveNhLHXZzVrS4HtaalBpgWXsxuPtTYDF5Sf+BIvMLp5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+2GzI2jSXTcHoxWhOpt9sCyGJs9SHIhn5HzDMDh7IwA=;
	b=GYX0z5s6V53BWuJD01HoO8Ng0Pu722KNpHxJK3xqI2+VPqkREl3g8E2m9gWX7m3hA/L4
	 quVXihvjVTZglMPKlnWSPJJTlUwEEq2YJlCR4cVgrm+MzHvbFKoboh09X6tqvKVN0aPyg
	 39V7xJwL/apfCK9eet2kqRiFiqqRh0A/pQuDal202pCF+tgcU5h9uZilcxC6rMDFQWSER
	 Yrmbt7PP4xAw2of9emgH+6HWi65FKuGuTCHVgiovyxy3irB2pZ2cpIZNfv1yVPIp1G0EB
	 +cOIQ5X1NmBQj+xrhxIbFBgIMl8TKVq+/LMlH3gHAtj98sDvIWbQgWnXAYIIKF0OZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azkSonTd;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CA3606A33F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CA3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azkSonTd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798028723; x=1829564723;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+2GzI2jSXTcHoxWhOpt9sCyGJs9SHIhn5HzDMDh7IwA=;
  b=azkSonTd6o9qG7m5uUUeCWQh2jby7ysoDKYdfHpoOAnTI9yxdnEZGb1j
   lTwTx3woCciL3Lp1zFQKkFu4Ff7AY8XIYcYnRlmx3gOeEvv1Kmv1Xc7Ld
   EIZPrWHLNSl5tf2bKFyoKInzeQt8YNBgpJEnZRa7hprKqiJeNOpC+wfVX
   CBtl76cO+DN1Xv0Tb/Z0UbnZkzGlbY4WujUpaNFC+C2lGDrv612ufHp75
   f7vtPfePidtnYs5hfgSL1q9ns63Yl8VI6vnPhzPVtcrpp9M8w0Mr0cP5H
   o3cDZIFc8lN/9XrJU3TQCXOXaihx8rm2uM2xOromXWQ23nmphTCfqJL6m
   g==;
X-CSE-ConnectionGUID: yxUvBz16Ra2x7PvnUE/Ffw==
X-CSE-MsgGUID: 5/hwOFqgThylK3soEr3iTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7161761"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7161761"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:25:22 -0800
X-CSE-ConnectionGUID: zFXpw2bJT/SqgeER/GNblg==
X-CSE-MsgGUID: Wb8m3a9vTZyCChxL4L0Fyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19303468"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 04:25:17 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.158])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 1DDF72FC43;
	Wed, 23 Dec 2026 12:25:15 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	Jiri Pirko <jiri@resnulli.us>,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jonathan Corbet <corbet@lwn.net>,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	jedrzej.jagielski@intel.com,
	anzaki@gmail.com,
	brett.creeley@amd.com,
	Petr Oros <poros@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [RFC net-next v9 04/13] ice: bump to 256qs for VF
Date: Wed, 23 Dec 2026 13:14:33 +0100
Message-ID: <20261223122453.121382-5-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
References: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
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

Adjust all bitmaps and arrays in ice to accept 256 VF queues.
Extend struct ice_vf::num_req_qs width to allow 256 queues.
Keep old/legacy size for virtchnl opcodes that were designed to accept
only up to 16 queues.

Raise also the limit for the default VF queue count to 256. New virtchnl
opcodes, needed to make use of more than 16 queues, are handled by
subsequent commits of this series, the work is split for easier review.
VIRTCHNL_OP_REQUEST_QUEUES keeps its limit of 16 queues for now, a later
commit raises it, together with a check that the queues fit in one free
range.

__ice_vsi_get_qs() falls back to scattered PF queues when no contiguous
range is free, but takes at most 16 of them. Fail instead for a VF that
doesn't fit in the scatter count, as a VF can now have more than 16
queues and must get all of them. Other VSI types keep the cut.

Disable only the queue pairs that passed validation when
ice_vc_cfg_qs_msg() fails, by their queue IDs instead of their index in
the message, as the queue config can now come in many messages.

num_qs of ice_aq_cfg_lan_txq() is u8, so one command can't move all 256
Tx queues of a VF to another LAG port. Move the last queue first, with
its own command, and move it back when the command for the rest fails.
Allocate struct ice_lag with kvzalloc_obj(), as its q_home table for
256 queues of each VF makes it about 66 KB.

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v8:
 * fail __ice_vsi_get_qs() only for VFs that don't fit in the scatter
   count, the PF cuts its count to 16 again, as before this patch; PF
   ethtool -L with no free contiguous range failed the VSI rebuild and
   oopsed in ice_get_channels() (Petr)
 * drop the ice_prepare_xdp_rings() error path change, XDP rings get
   cut to the scatter count again; it will be sent as a separate fix (me)
 * survive a failed VF VSI rebuild: skip the queue maps and q_vectors
   that it freed, in the VF reset, VF teardown and VF register setup
   paths, as a VF with too many queues for one free range now fails
   instead of being cut (me)
 * reject sriov_vf_msix_count above the VF queue limit
 * LAG: move the last of 256 queues first, with its own command, and
   move it back when the command for the other 255 fails, instead of
   commands of up to U8_MAX queues (me)

v7:
 * fail __ice_vsi_get_qs() when the queues don't fit in the scatter
   count, instead of cutting the count to 16, while the VSI kept all its
   rings, and the rest of them used PF queue 0; don't clear XDP queue
   bits after such failure, ice_prepare_xdp_rings() got none (me)
 * keep the VIRTCHNL_OP_REQUEST_QUEUES limit of 16 here, raise it only
   in "ice: support up to 256 VF queues", with the check that the queues
   fit in one free range; in between, a request for more than 16 queues
   could fail the VF reset (me)
 * commit message: describe the ice_vc_cfg_qs_msg() rollback fix, the
   LAG queue moves in commands of up to U8_MAX queues, and the
   kvzalloc_obj() of struct ice_lag (me)

v5:
 * LAG: call ice_aq_cfg_lan_txq() for up to U8_MAX queues at a time, as
   num_qs of the command is u8, 256 VF queues were sent as 0 (Sashiko)

v3:
 * fix rollback in ice_vc_cfg_qs_msg() to disable queues by their IDs,
   not by qpair index, as config could be now split into many messages;
   unwind only the entries that got past validation (Sashiko)

v2:
 * change ice_lag allocations to kvzalloc(), as they have grown to
   66KB (Sashiko)
 * commit message: mention that the default and requested VF queue
   limits are raised already here, while more than 16 queues are
   enabled by subsequent commits

Sashiko suggestions I don't want to apply:
 S: there is an existing error handling issue in ice_init_lag()
 me: pre-existing and unrelated, will be fixed separately
---
 drivers/net/ethernet/intel/ice/ice.h         |  1 +
 drivers/net/ethernet/intel/ice/ice_lag.h     |  2 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.h  |  9 +--
 drivers/net/ethernet/intel/ice/ice_base.c    | 11 ++--
 drivers/net/ethernet/intel/ice/ice_lag.c     | 59 ++++++++++++++++----
 drivers/net/ethernet/intel/ice/ice_lib.c     | 14 ++++-
 drivers/net/ethernet/intel/ice/ice_sriov.c   |  8 ++-
 drivers/net/ethernet/intel/ice/ice_vf_lib.c  | 14 +++--
 drivers/net/ethernet/intel/ice/virt/queues.c | 20 ++++---
 9 files changed, 99 insertions(+), 39 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index caf2c8f26cd5..183fe33a867a 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -261,6 +261,7 @@ struct ice_qs_cfg {
 	u16 *vsi_map;
 	u16 vsi_map_offset;
 	u8 mapping_mode;
+	bool no_cut;	/* fail rather than scatter fewer queues */
 };
 
 struct ice_sw {
diff --git a/drivers/net/ethernet/intel/ice/ice_lag.h b/drivers/net/ethernet/intel/ice/ice_lag.h
index 4bfffecbdc97..39f6a6cc844d 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.h
+++ b/drivers/net/ethernet/intel/ice/ice_lag.h
@@ -52,7 +52,7 @@ struct ice_lag {
 	u8 bond_lport_sec; /* lport values for secondary PF */
 
 	/* q_home keeps track of which interface the q is currently on */
-	u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_QS_PER_VF_VCV1];
+	u8 q_home[ICE_MAX_SRIOV_VFS][ICE_MAX_QS_PER_VF];
 
 	/* placeholder VSI for hanging VF queues from on secondary interface */
 	struct ice_vsi *sec_vf[ICE_MAX_SRIOV_VFS];
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.h b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
index 4959ecee0c21..a9e95c85bc98 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.h
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
@@ -21,6 +21,7 @@
 /* VF resource constraints */
 /* for "old" virtchnl opcodes that accept up to 16 queues */
 #define ICE_MAX_QS_PER_VF_VCV1	16
+#define ICE_MAX_QS_PER_VF	256
 
 struct ice_pf;
 struct ice_vf;
@@ -162,8 +163,8 @@ struct ice_vf {
 	u8 dev_lan_addr[ETH_ALEN];
 	u8 hw_lan_addr[ETH_ALEN];
 	struct ice_time_mac legacy_last_added_umac;
-	DECLARE_BITMAP(txq_ena, ICE_MAX_QS_PER_VF_VCV1);
-	DECLARE_BITMAP(rxq_ena, ICE_MAX_QS_PER_VF_VCV1);
+	DECLARE_BITMAP(txq_ena, ICE_MAX_QS_PER_VF);
+	DECLARE_BITMAP(rxq_ena, ICE_MAX_QS_PER_VF);
 	struct ice_vlan port_vlan_info;	/* Port VLAN ID, QoS, and TPID */
 	struct virtchnl_vlan_caps vlan_v2_caps;
 	struct ice_mbx_vf_info mbx_info;
@@ -185,7 +186,7 @@ struct ice_vf {
 	DECLARE_BITMAP(vf_states, ICE_VF_STATES_NBITS);	/* VF runtime states */
 
 	unsigned long vf_caps;		/* VF's adv. capabilities */
-	u8 num_req_qs;			/* num of queue pairs requested by VF */
+	u16 num_req_qs;			/* num of queue pairs requested by VF */
 	u16 num_mac;
 	u16 num_mac_lldp;
 	u16 num_vf_qs;			/* num of queue configured per VF */
@@ -206,7 +207,7 @@ struct ice_vf {
 	u16 lldp_recipe_id;
 	u16 lldp_rule_id;
 
-	struct ice_vf_qs_bw qs_bw[ICE_MAX_QS_PER_VF_VCV1];
+	struct ice_vf_qs_bw qs_bw[ICE_MAX_QS_PER_VF];
 };
 
 /* Flags for controlling behavior of ice_reset_vf */
diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..65958ab4dc78 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -815,16 +815,18 @@ int ice_vsi_cfg_rxqs(struct ice_vsi *vsi)
  * @qs_cfg: gathered variables needed for pf->vsi queues assignment
  *
  * This function first tries to find contiguous space. If it is not successful,
- * it tries with the scatter approach.
+ * it tries with the scatter approach, with at most scatter_count queues, or
+ * fails if more are needed and @qs_cfg->no_cut is set.
  *
  * Return 0 on success and -ENOMEM in case of no left space in PF queue bitmap
  */
 int __ice_vsi_get_qs(struct ice_qs_cfg *qs_cfg)
 {
 	int ret = 0;
 
 	ret = __ice_vsi_get_qs_contig(qs_cfg);
-	if (ret) {
+	if (ret && (!qs_cfg->no_cut ||
+		    qs_cfg->q_count <= qs_cfg->scatter_count)) {
 		/* contig failed, so try with scatter approach */
 		qs_cfg->mapping_mode = ICE_VSI_MAP_SCATTER;
 		qs_cfg->q_count = min_t(unsigned int, qs_cfg->q_count,
@@ -994,8 +996,9 @@ void ice_vsi_free_q_vectors(struct ice_vsi *vsi)
 {
 	int v_idx;
 
-	ice_for_each_q_vector(vsi, v_idx)
-		ice_free_q_vector(vsi, v_idx);
+	if (vsi->q_vectors)
+		ice_for_each_q_vector(vsi, v_idx)
+			ice_free_q_vector(vsi, v_idx);
 
 	vsi->num_q_vectors = 0;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index f1ad29d0a8e6..3ce3f3405271 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -549,6 +549,46 @@ ice_lag_qbuf_recfg(struct ice_hw *hw, struct ice_aqc_cfg_txqs_buf *qbuf,
 	return count;
 }
 
+/**
+ * ice_lag_cfg_lan_txq - reconfigure queues for a new port
+ * @hw: HW struct to send the command on
+ * @qbuf: buffer filled by ice_lag_qbuf_recfg()
+ * @numq: number of queues in @qbuf
+ * @oldport: lport of the current queues location
+ * @newport: lport of the destination queues location
+ *
+ * Return: 0 on success, negative on failure.
+ */
+static int
+ice_lag_cfg_lan_txq(struct ice_hw *hw, struct ice_aqc_cfg_txqs_buf *qbuf,
+		    u16 numq, u8 oldport, u8 newport)
+{
+	DEFINE_RAW_FLEX(struct ice_aqc_cfg_txqs_buf, last, queue_info, 1);
+	u16 orig_numq = numq;
+	int err;
+
+	if (numq > U8_MAX) {
+		last->queue_info[0] = qbuf->queue_info[numq - 1];
+		err = ice_aq_cfg_lan_txq(hw, last, __struct_size(last), 1,
+					 oldport, newport,
+					 ICE_AQC_Q_CFG_TC_CHNG, NULL);
+		if (err)
+			return err;
+		numq--;
+	}
+
+	err = ice_aq_cfg_lan_txq(hw, qbuf, struct_size(qbuf, queue_info, numq),
+				 numq, oldport, newport,
+				 ICE_AQC_Q_CFG_TC_CHNG, NULL);
+	if (err && numq != orig_numq)
+		if (ice_aq_cfg_lan_txq(hw, last, __struct_size(last), 1, newport,
+				       oldport, ICE_AQC_Q_CFG_TC_CHNG, NULL))
+			dev_err(ice_hw_to_dev(hw), "Failed to move the last Tx queue back to port %u\n",
+				oldport);
+
+	return err;
+}
+
 /**
  * ice_lag_get_sched_parent - locate or create a sched node parent
  * @hw: HW struct for getting parent in
@@ -689,8 +729,7 @@ ice_lag_move_vf_node_tc(struct ice_lag *lag, u8 oldport, u8 newport,
 		goto qbuf_none;
 	}
 
-	if (ice_aq_cfg_lan_txq(&lag->pf->hw, qbuf, qbuf_size, valq, oldport,
-			       newport, ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
+	if (ice_lag_cfg_lan_txq(&lag->pf->hw, qbuf, valq, oldport, newport)) {
 		dev_warn(dev, "Failure to configure queues for LAG failover\n");
 		goto qbuf_err;
 	}
@@ -1277,9 +1316,8 @@ ice_lag_reclaim_vf_tc(struct ice_lag *lag, struct ice_hw *src_hw, u16 vsi_num,
 		goto reclaim_none;
 	}
 
-	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq,
-			       src_hw->port_info->lport, hw->port_info->lport,
-			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
+	if (ice_lag_cfg_lan_txq(hw, qbuf, valq, src_hw->port_info->lport,
+				hw->port_info->lport)) {
 		dev_warn(dev, "Failure to configure queues for LAG failover\n");
 		goto reclaim_qerr;
 	}
@@ -2495,9 +2533,8 @@ ice_lag_move_vf_nodes_tc_sync(struct ice_lag *lag, struct ice_hw *dest_hw,
 		goto sync_none;
 	}
 
-	if (ice_aq_cfg_lan_txq(hw, qbuf, qbuf_size, valq, hw->port_info->lport,
-			       dest_hw->port_info->lport,
-			       ICE_AQC_Q_CFG_TC_CHNG, NULL)) {
+	if (ice_lag_cfg_lan_txq(hw, qbuf, valq, hw->port_info->lport,
+				dest_hw->port_info->lport)) {
 		dev_warn(dev, "Failure to configure queues for LAG reset rebuild\n");
 		goto sync_qerr;
 	}
@@ -2577,7 +2614,7 @@ int ice_init_lag(struct ice_pf *pf)
 	if (!ice_is_feature_supported(pf, ICE_F_SRIOV_LAG))
 		return 0;
 
-	pf->lag = kzalloc_obj(*lag);
+	pf->lag = kvzalloc_obj(*lag);
 	if (!pf->lag)
 		return -ENOMEM;
 	lag = pf->lag;
@@ -2651,7 +2688,7 @@ int ice_init_lag(struct ice_pf *pf)
 	ice_free_hw_res(&pf->hw, ICE_AQC_RES_TYPE_RECIPE, 1,
 			&lag->pf_recipe);
 lag_error:
-	kfree(lag);
+	kvfree(lag);
 	pf->lag = NULL;
 	return err;
 }
@@ -2680,7 +2717,7 @@ void ice_deinit_lag(struct ice_pf *pf)
 	ice_free_hw_res(&pf->hw, ICE_AQC_RES_TYPE_RECIPE, 1,
 			&pf->lag->lport_recipe);
 
-	kfree(lag);
+	kvfree(lag);
 
 	pf->lag = NULL;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index f2730fa7bef1..b9c480699b05 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -876,17 +876,19 @@ static int ice_vsi_get_qs(struct ice_vsi *vsi)
 		.scatter_count = ICE_MAX_SCATTER_TXQS,
 		.vsi_map = vsi->txq_map,
 		.vsi_map_offset = 0,
-		.mapping_mode = ICE_VSI_MAP_CONTIG
+		.mapping_mode = ICE_VSI_MAP_CONTIG,
+		.no_cut = vsi->type == ICE_VSI_VF,
 	};
 	struct ice_qs_cfg rx_qs_cfg = {
 		.qs_mutex = &pf->avail_q_mutex,
 		.pf_map = pf->avail_rxqs,
 		.pf_map_size = pf->max_pf_rxqs,
 		.q_count = vsi->alloc_rxq,
 		.scatter_count = ICE_MAX_SCATTER_RXQS,
 		.vsi_map = vsi->rxq_map,
 		.vsi_map_offset = 0,
-		.mapping_mode = ICE_VSI_MAP_CONTIG
+		.mapping_mode = ICE_VSI_MAP_CONTIG,
+		.no_cut = vsi->type == ICE_VSI_VF,
 	};
 	int ret;
 
@@ -915,6 +917,9 @@ static void ice_vsi_put_qs(struct ice_vsi *vsi)
 	struct ice_pf *pf = vsi->back;
 	int i;
 
+	if (!vsi->txq_map || !vsi->rxq_map)
+		return;
+
 	mutex_lock(&pf->avail_q_mutex);
 
 	ice_for_each_alloc_txq(vsi, i) {
@@ -1062,7 +1067,7 @@ static void ice_vsi_set_rss_params(struct ice_vsi *vsi)
 				      max_rss_size);
 		break;
 	case ICE_VSI_VF:
-		vsi->rss_size = ICE_MAX_QS_PER_VF_VCV1;
+		vsi->rss_size = ICE_MAX_QS_PER_VF;
 		break;
 	case ICE_VSI_LB:
 		break;
@@ -2193,6 +2198,9 @@ bool ice_vsi_is_rx_queue_active(struct ice_vsi *vsi)
 	struct ice_hw *hw = &pf->hw;
 	int i;
 
+	if (!vsi->rxq_map)
+		return false;
+
 	ice_for_each_rxq(vsi, i) {
 		u32 rx_reg;
 		int pf_q;
diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index 22549bc3a64f..044cd585690c 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -294,6 +294,8 @@ static void ice_ena_vf_q_mappings(struct ice_vf *vf, u16 max_txq, u16 max_rxq)
 
 	if (WARN_ON(!vsi))
 		return;
+	if (!vsi->txq_map || !vsi->rxq_map)
+		return;
 
 	/* set regardless of mapping mode */
 	wr32(hw, VPLAN_TXQ_MAPENA(vf->vf_id), VPLAN_TXQ_MAPENA_TX_ENA_M);
@@ -410,15 +412,15 @@ static int ice_set_per_vf_res(struct ice_pf *pf, u16 num_vfs)
 	}
 
 	num_txq = min_t(u16, num_msix_per_vf - ICE_NONQ_VECS_VF,
-			ICE_MAX_QS_PER_VF_VCV1);
+			ICE_MAX_QS_PER_VF);
 	avail_qs = ice_get_avail_txq_count(pf) / num_vfs;
 	if (!avail_qs)
 		num_txq = 0;
 	else if (num_txq > avail_qs)
 		num_txq = rounddown_pow_of_two(avail_qs);
 
 	num_rxq = min_t(u16, num_msix_per_vf - ICE_NONQ_VECS_VF,
-			ICE_MAX_QS_PER_VF_VCV1);
+			ICE_MAX_QS_PER_VF);
 	avail_qs = ice_get_avail_rxq_count(pf) / num_vfs;
 	if (!avail_qs)
 		num_rxq = 0;
@@ -974,6 +976,8 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 		return 0;
 
 	queues = msix_vec_count;
+	if (queues > ICE_MAX_QS_PER_VF)
+		return -EINVAL;
 	/* add 1 MSI-X for OICR */
 	msix_vec_count += 1;
 
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index b2268237c208..4a3ee0279506 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -528,8 +528,8 @@ static void ice_vf_rebuild_host_cfg(struct ice_vf *vf)
 static void ice_set_vf_state_qs_dis(struct ice_vf *vf)
 {
 	/* Clear Rx/Tx enabled queues flag */
-	bitmap_zero(vf->txq_ena, ICE_MAX_QS_PER_VF_VCV1);
-	bitmap_zero(vf->rxq_ena, ICE_MAX_QS_PER_VF_VCV1);
+	bitmap_zero(vf->txq_ena, ICE_MAX_QS_PER_VF);
+	bitmap_zero(vf->rxq_ena, ICE_MAX_QS_PER_VF);
 	clear_bit(ICE_VF_STATE_QS_ENA, vf->vf_states);
 }
 
@@ -875,6 +875,9 @@ void ice_reset_interrupts(struct ice_vsi *vsi)
 	struct ice_hw *hw = &pf->hw;
 	int i;
 
+	if (!vsi->txq_map || !vsi->rxq_map)
+		return;
+
 	ice_for_each_alloc_rxq(vsi, i)
 		wr32(hw, QINT_RQCTL(vsi->rxq_map[i]), 0);
 
@@ -1092,7 +1095,8 @@ void ice_dis_vf_qs(struct ice_vf *vf)
 		return;
 
 	ice_vsi_stop_lan_tx_rings(vsi, ICE_NO_RESET, vf->vf_id);
-	ice_vsi_stop_all_rx_rings(vsi);
+	if (vsi->rxq_map)
+		ice_vsi_stop_all_rx_rings(vsi);
 	ice_set_vf_state_qs_dis(vf);
 }
 
@@ -1255,8 +1259,8 @@ bool ice_is_vf_trusted(struct ice_vf *vf)
  */
 bool ice_vf_has_no_qs_ena(struct ice_vf *vf)
 {
-	return bitmap_empty(vf->rxq_ena, ICE_MAX_QS_PER_VF_VCV1) &&
-	       bitmap_empty(vf->txq_ena, ICE_MAX_QS_PER_VF_VCV1);
+	return bitmap_empty(vf->rxq_ena, ICE_MAX_QS_PER_VF) &&
+	       bitmap_empty(vf->txq_ena, ICE_MAX_QS_PER_VF);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/virt/queues.c b/drivers/net/ethernet/intel/ice/virt/queues.c
index 2667634e3c8c..a8a2f5e5b322 100644
--- a/drivers/net/ethernet/intel/ice/virt/queues.c
+++ b/drivers/net/ethernet/intel/ice/virt/queues.c
@@ -681,7 +681,7 @@ int ice_vc_cfg_q_bw(struct ice_vf *vf, u8 *msg)
 		goto err;
 	}
 
-	if (qbw->num_queues > ICE_MAX_QS_PER_VF_VCV1 ||
+	if (qbw->num_queues > ICE_MAX_QS_PER_VF ||
 	    qbw->num_queues > min_t(u16, vsi->alloc_txq, vsi->alloc_rxq)) {
 		dev_err(ice_pf_to_dev(vf->pf), "VF-%d trying to configure more than allocated number of queues: %d\n",
 			vf->vf_id, min_t(u16, vsi->alloc_txq, vsi->alloc_rxq));
@@ -773,7 +773,7 @@ int ice_vc_cfg_q_quanta(struct ice_vf *vf, u8 *msg)
 		goto err;
 	}
 
-	if (end_qid > ICE_MAX_QS_PER_VF_VCV1 ||
+	if (end_qid > ICE_MAX_QS_PER_VF ||
 	    end_qid > min_t(u16, vsi->alloc_txq, vsi->alloc_rxq)) {
 		dev_err(ice_pf_to_dev(vf->pf), "VF-%d trying to configure more than allocated number of queues: %d\n",
 			vf->vf_id, min_t(u16, vsi->alloc_txq, vsi->alloc_rxq));
@@ -822,9 +822,9 @@ int ice_vc_cfg_qs_msg(struct ice_vf *vf, u8 *msg)
 	struct virtchnl_vsi_queue_config_info *qci =
 	    (struct virtchnl_vsi_queue_config_info *)msg;
 	struct virtchnl_queue_pair_info *qpi;
+	int i, q_idx, last_valid = -1;
 	struct ice_pf *pf = vf->pf;
 	struct ice_vsi *vsi;
-	int i = -1, q_idx;
 	bool ena_ts;
 	u8 act_prt;
 
@@ -841,7 +841,7 @@ int ice_vc_cfg_qs_msg(struct ice_vf *vf, u8 *msg)
 	if (!vsi)
 		goto error_param;
 
-	if (qci->num_queue_pairs > ICE_MAX_QS_PER_VF_VCV1 ||
+	if (qci->num_queue_pairs > ICE_MAX_QS_PER_VF ||
 	    qci->num_queue_pairs > min_t(u16, vsi->alloc_txq, vsi->alloc_rxq)) {
 		dev_err(ice_pf_to_dev(pf), "VF-%d requesting more than supported number of queues: %d\n",
 			vf->vf_id, min_t(u16, vsi->alloc_txq, vsi->alloc_rxq));
@@ -877,6 +877,7 @@ int ice_vc_cfg_qs_msg(struct ice_vf *vf, u8 *msg)
 		if (q_idx >= vsi->alloc_txq || q_idx >= vsi->alloc_rxq) {
 			goto error_param;
 		}
+		last_valid = i;
 
 		/* copy Tx queue info from VF into VSI */
 		if (qpi->txq.ring_len > 0) {
@@ -967,13 +968,14 @@ int ice_vc_cfg_qs_msg(struct ice_vf *vf, u8 *msg)
 				     VIRTCHNL_STATUS_SUCCESS, NULL, 0);
 error_param:
 	/* disable whatever we can */
-	for (; i >= 0; i--) {
-		if (ice_vsi_ctrl_one_rx_ring(vsi, false, i, true))
+	for (; last_valid >= 0; last_valid--) {
+		q_idx = qci->qpair[last_valid].rxq.queue_id;
+		if (ice_vsi_ctrl_one_rx_ring(vsi, false, q_idx, true))
 			dev_err(ice_pf_to_dev(pf), "VF-%d could not disable RX queue %d\n",
-				vf->vf_id, i);
-		if (ice_vf_vsi_dis_single_txq(vf, vsi, i))
+				vf->vf_id, q_idx);
+		if (ice_vf_vsi_dis_single_txq(vf, vsi, q_idx))
 			dev_err(ice_pf_to_dev(pf), "VF-%d could not disable TX queue %d\n",
-				vf->vf_id, i);
+				vf->vf_id, q_idx);
 	}
 
 	ice_lag_complete_vf_reset(pf->lag, act_prt);
-- 
2.51.1

