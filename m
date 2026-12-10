Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899263;
	b=vd7NQoIh6q6nrfPINnTdlPrbFgNyz7JVbt8IZKwwgjAY/LCPR2cnzOI/2BYwe+QrHUk0
	 dgVng81pIMqfCQZz+S7mzjLptGVDDhwoyOvR3XG3DYNxpdxLJwosQ8/28l6ChgCigLPl3
	 A76YYzJpJuTimiNX7ndsI0M/NqTV9SuDeQOBfK4Eep30mFolEUyK3YOo35oroXpkzDGKk
	 9rKh4IaRrQdMoizJHQDfRrOidFZdFtn4gpavDuNxTj8wW+vVOWgFkz72mTtgO+Dfo89Rt
	 31xVw2lz3S+MOGeaBdGtwDHxCdSjef92BWeICpDJUCGcVF4pKubsx+7umkRLDTwLaEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+gbfwZiz8yX/tb4/DHnkcWXRsfUHTowRAd1QsWl48OA=;
	b=3pV2W40T79k98lp/0Hi/YQQAQqQYfrK1vx52vctOGUKl+YztwWQhsX1aKZJYnpccxRBD
	 nAOj8bVq/zBsut4WWaWdGUR8pmnERYYyGtFs0P8jAu+g6cm7CNSFmKXuuhawL3U0k0EOd
	 dtHK0OU4MasYWnCMq3pKEe52FRkuwrsVVqOeBnD3YUyTBAEkGFZUn9iO7khUBBGr40pG6
	 a2zhEAlyeQl4QukmerB8l+M8fQNYZaYeGU3XiKtiz+h8cRpUGdabpmK7T62kl4c4r46We
	 lwlELth42AQBa9sBRTDFmcBwVOmRGnbNKq0E/xDWPuzvbSaVKHI7fyuw2gki9pDy/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jbsw/N3h";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37751606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37751606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jbsw/N3h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796899263; x=1828435263;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+gbfwZiz8yX/tb4/DHnkcWXRsfUHTowRAd1QsWl48OA=;
  b=jbsw/N3hgPUOn+CnatluhzG2rd/R3g3pTFVLoUxkDeXz8nmCS6f5XMJt
   0hpt75GUIPQj1/2dPi1XclqGgwmt9TUJTTU9P7nFcMdB+3ipDrzSsT2ot
   lzr3ycOM+7qWfB3EDzQVm84vnnT/WmDzg/xqPsbKlpxXCUnmbSJs8Os2w
   VNJ2BHpCsALdtr6UghZFyEUq0qmsh2QjTA2IRhZ+H8EJBHRH4CoTQ2Lwg
   EIGsS9EVNK4itisij9R0vvQmwGwBVn+Fq26QCoa9URPoFUAk0x//lgN2+
   ipQA2EGr7NkAQuZ/8AY/KvmiHs/s5EihF1OGW07uX+4ZpU0NOvJ5Wqhps
   Q==;
X-CSE-ConnectionGUID: z03ww/6lTA+xneji+CmNkQ==
X-CSE-MsgGUID: zV60Um34SkOHIdn5/73LSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5796374"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5796374"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:41:02 -0800
X-CSE-ConnectionGUID: sFxDKvC1Rtaer6pbO4Poag==
X-CSE-MsgGUID: VkSTrTJlTAyZxUhahNiwDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15448263"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 02:41:00 -0800
Received: from pkitszel-desk1.igk.intel.com (pkitszel-desk1.igk.intel.com [10.217.180.211])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 8FF202876A;
	Thu, 10 Dec 2026 10:40:58 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	jacob.e.keller@intel.com,
	kuba@kernel.org,
	poros@redhat.com,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [net-next 1/2] ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
Date: Thu, 10 Dec 2026 11:44:07 +0100
Message-ID: <20261210104933.232032-2-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
References: <20261210104933.232032-1-przemyslaw.kitszel@intel.com>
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

ice_tear_down_devlink_rate_tree() frees the devlink rate nodes with
devl_rate_nodes_destroy(), but leaves ice_sched_node::rate_node pointing at
them. The pointers are only reset when the last representor goes away, in
ice_eswitch_detach().

If DCB is turned on and off again while representors exist, the next
ice_devlink_rate_init_tx_topology() (e.g. on adding an SF port) sees the
stale pointers as already exported nodes and passes one of them as the
parent to devl_rate_leaf_create(), which writes to freed memory.

Clear the pointers before destroying the nodes, as ice_eswitch_detach() does.

dcbnl ops can call ice_tear_down_devlink_rate_tree() while a reset is in
flight, or after a failed one, when the Tx scheduler tree is gone. Make
ice_devlink_rate_clear_tx_topology() skip the clearing then, as other Tx
scheduler helpers do when the port is not ready.

Reproducer:
  PF=eth3
  BDF=$(basename $(readlink /sys/class/net/$PF/device))
  ethtool --set-priv-flags $PF fw-lldp-agent off
  devlink dev eswitch set pci/$BDF mode switchdev
  echo 1 > /sys/class/net/$PF/device/sriov_numvfs
  dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:50 1:50 prio-tc all:0 4:1
  dcb ets set dev $PF tc-tsa all:ets tc-bw all:0 0:100 prio-tc all:0
  devlink port add pci/$BDF flavour pcisf pfnum 0 sfnum 1

  BUG: KASAN: slab-use-after-free in devl_rate_leaf_create+0x109/0x390

Fixes: 86197ad5800b ("ice: set Tx topology every time new repr is added")
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 drivers/net/ethernet/intel/ice/devlink/devlink.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..80c79d167c95 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -705,6 +705,7 @@ void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
 	}
 	mutex_unlock(&pf->vfs.table_lock);
 
+	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
 	devl_rate_nodes_destroy(devlink);
 	devl_unlock(devlink);
 }
@@ -842,6 +843,10 @@ void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi)
 {
 	struct ice_port_info *pi = vsi->port_info;
 
+	/* the Tx scheduler tree is gone during a reset */
+	if (pi->port_state != ICE_SCHED_PORT_STATE_READY)
+		return;
+
 	mutex_lock(&pi->sched_lock);
 	ice_clear_rate_nodes(pi->root->children[0]);
 	mutex_unlock(&pi->sched_lock);
-- 
2.54.0

