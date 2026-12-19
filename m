Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654677;
	b=Y0je/GvH3pnJGwxno1cWasWYLPCSeDVcYCA6Yq9USDLxuwcaMwJ0DSSTZ/tStCSsw19i
	 LJvVMHpvomxCN8uYzsa/Q6Y8Bo7N+Yr+9YJHSi2nY5qZLXlUEilnIg2pTz0ijRRaqyLjp
	 sr1lWSiU9St0069Vm4nB5mQqE/G/7xJotLsZMl9jJtIE8TADlNGY8vQH/yBLLn3IGtGFk
	 80NsWd/bldpzqcaAYxtytCvNclmjG0ql/Tr8trX4ipzUeFtyJ7gmCI7eTrsCf6iy+Kk6w
	 9y35QVet6r9UXv+lM3L26FB0qQVvDDHoirKWXnC/YZ8mvvhw/NWNDF+7+M6RygoYGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654677;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NnbcPg9itc4cJNl4dtHzOqUEcEkfpuiGcVulxjGhuWw=;
	b=KkCWBb9HPks/nqThM10gVjkjxQID/kb4yIc887HtSVCkUTDroU5XKOMu/dcuVwzaMwef
	 Ca42vLVn2wR1egXsnZH11J5DcDm8qaSbftFYxFV6N9xfNThF19B4hqu4s+oKenRGCKbEf
	 yz257O/z/NqmwvZO2KtBO/Ds2P0xQZ0Z7MU5OaIKdufMarWJGJrLJhLEFdrXCV5kz7GNl
	 aEj2ob2GLuJGDnEAtAmEAKnbWx18Dh0C5t1xYiWppW5HEo3aoqCi3ELJKo1zTi5iXEnTp
	 U4Bo7APrXbSPQdeVpR0uFWEEIOD28jk010dn1FPUUEBI7yir4MALLbDKPOyPGSczzbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eB+VueCC;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2962C606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2962C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eB+VueCC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797654677; x=1829190677;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=r2Q1jeLQqQeZ7HioTXPZ9VH5LIuwlmuwPfcU714uum0=;
  b=eB+VueCCsgxyP6rDPwp8xUm/z+6rqpwU6GTpyuzd8wMzdMP3T7Acp2+N
   WtB6hZu5ZtBKmeC+qF68km5dVlc8YNwCcJ0gdqyIC6BCAcrKsfoqh56SQ
   LROguuMIzJuX+MavE28n9OJqqFUBlh/Ddg6ZeuWnwCt29wWokKGyYnY+b
   NzYseEZH9CRV+oFSZoOTWs0aKYvdkWS8JJonAQy9SvTmM8jtYvaaoy6OA
   uP3vn3GaVQS/yOfMzFaA5mZU6bQwzEo5EHh96WFXibtVHm3nGbqD9sQH+
   USeHdQqNKI4/q0Aqqxr+trgxPoWgkcTMZssZI+nqvgy28QCgxhpiajnSj
   A==;
X-CSE-ConnectionGUID: Lbjmc/hySaqogCRHRIUWsA==
X-CSE-MsgGUID: KLpJ5+S+QKOiYwFq8f3/9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="194415"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="194415"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:31:17 -0800
X-CSE-ConnectionGUID: dB03VhxMSAWP8S/zu8N05A==
X-CSE-MsgGUID: keLFAKj0R5KtTdaTetWYBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17909372"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by orviesa005.jf.intel.com with ESMTP; 18 Dec 2026 20:31:14 -0800
Received: from pkitszel-desk.intel.com (unknown [10.245.244.250])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id 224723585;
	Sat, 19 Dec 2026 04:31:12 +0000 (GMT)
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
Subject: [PATCH net-next v2 1/2] ice: clear stale rate_node pointers in ice_tear_down_devlink_rate_tree()
Date: Sat, 19 Dec 2026 05:23:01 +0100
Message-ID: <20261219043108.70389-2-przemyslaw.kitszel@intel.com>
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
devl_rate_nodes_destroy() calls the node delete and set parent ops with no
extack, and they use pi->root before they return early on that; check the
extack first.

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
v2:
 * check extack before using pi->root in the node delete and set parent
   ops, devl_rate_nodes_destroy() calls them also during a reset (Willem)
 * check port_state under sched_lock, ice_sched_clear_port() frees the
   tree under it (me)
---
 drivers/net/ethernet/intel/ice/devlink/devlink.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..ce411730ee8f 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -705,6 +705,7 @@ void ice_tear_down_devlink_rate_tree(struct ice_pf *pf)
 	}
 	mutex_unlock(&pf->vfs.table_lock);
 
+	ice_devlink_rate_clear_tx_topology(ice_get_main_vsi(pf));
 	devl_rate_nodes_destroy(devlink);
 	devl_unlock(devlink);
 }
@@ -843,7 +844,9 @@ void ice_devlink_rate_clear_tx_topology(struct ice_vsi *vsi)
 	struct ice_port_info *pi = vsi->port_info;
 
 	mutex_lock(&pi->sched_lock);
-	ice_clear_rate_nodes(pi->root->children[0]);
+	/* the Tx scheduler tree is gone during a reset */
+	if (pi->port_state == ICE_SCHED_PORT_STATE_READY)
+		ice_clear_rate_nodes(pi->root->children[0]);
 	mutex_unlock(&pi->sched_lock);
 }
 
@@ -999,11 +1002,14 @@ static int ice_devlink_rate_node_del(struct devlink_rate *rate_node, void *priv,
 	struct ice_sched_node *node, *tc_node;
 	struct ice_port_info *pi;
 
+	if (!extack)
+		return 0;
+
 	pi = ice_get_pi_from_dev_rate(rate_node);
 	tc_node = pi->root->children[0];
 	node = priv;
 
-	if (!rate_node->parent || !node || tc_node == node || !extack)
+	if (!rate_node->parent || !node || tc_node == node)
 		return 0;
 
 	if (!ice_enable_custom_tx(devlink_priv(rate_node->devlink)))
@@ -1152,12 +1158,12 @@ static int ice_devlink_set_parent(struct devlink_rate *devlink_rate,
 	u32 node_teid;
 	int status;
 
-	tc_node = pi->root->children[0];
-	node = priv;
-
 	if (!extack)
 		return 0;
 
+	tc_node = pi->root->children[0];
+	node = priv;
+
 	if (!ice_enable_custom_tx(devlink_priv(devlink_rate->devlink)))
 		return -EBUSY;
 
-- 
2.51.1

