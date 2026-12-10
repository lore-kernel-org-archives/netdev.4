Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901274;
	b=3s//v3vuCUGNeR+KN9XA1q3D/KJft1zc7W4kfdgQYix9eC1w87BrUl4nCBeVjWeas6zh
	 hpQIACwFGrYyURW01Sgw1GvK5mpg2CnRoVB8dtS72c1HHjzNJTgWYD1Gm9HBW+OdWRo5z
	 Ropu61247mD/BiyXzyCre1+AZdbU33tJ96ujdAPCW4+yDqV8uF40nhjZS/oT8Prj8mS4D
	 FhyYju0lfNHqazUa0Gdv3BpOxXsugl5oW4mRhq4VFo6GGkI9xmyNt5uouD0DFgnYRdUvP
	 gaAxzZ4OTxOY1fEumD/80LWCs+KL5tlzC4EnJHdiPHnVd2AjZjzGt32GtK+bTWBvaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T1xbtSplXJJAfRh7EZ/mR7jReXrJnyNO+lQrBuE8Szs=;
	b=kJ5gsiKnvoEMTkEvpYpTqUD1RPw3FelquIBaB734V5KLVs3IOd4XU0QW2JM1IJEluASK
	 fNRjjNsmI6vq08OpJEMHcr38AuwidEtVuWT/kyaFaaQwNrkii9kwXccIzYvMQaCulvmLq
	 6/VMZpoRGYotHuT8aO2JBShCUzShzfzTI3TlIYxAZMvbGq9AlZH2lIxJerIbNOiidVYbb
	 1rv0DPIVFi2p5YxSkQtoJe3hUjIbKK+rcZpiUYm9lYnYj5OiiS4+OCf+0z/3doNVuVG7O
	 LGSoOJdm0nKugbobV/F138aPYELkJs10m1/YCIUE/nwWtdD4hzW3BGZDTVMcExPy6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="S/0VG2vZ";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF40606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S/0VG2vZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796901275; x=1828437275;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=T1xbtSplXJJAfRh7EZ/mR7jReXrJnyNO+lQrBuE8Szs=;
  b=S/0VG2vZXWCPgtJGMUdFxjeagZiPy+zHVZmZDgI7ZZMRlJwA30q01cns
   3WCInhRuHqHxjd+veSbQ+WBwn/nmg4RSLAJ72RIZZzkXh2+olg/KTz+qu
   9uu9o4dm8linnKx//EKSVXU2hw/p3XYHR12UZM2LBPGSjJCgaeVgAf/dz
   zu7RoLm1n+iFz5TBHlLUHcCVSSLsc75QhMShoMx6Zz9uu0Qntu1LmSLST
   uo99ydlItM7Lt9ZeEWfvZX1shUSOF9Iz5lnNrHHAiKk9GJEJi9XLfMVrR
   ViIOv3RFNhe8ZqPkIQMQaqGO6scjYfq8gLshzy3ZqyrfUFJyvigUxXyNB
   w==;
X-CSE-ConnectionGUID: itMvVo1TQn2Q6AAi7A4RmA==
X-CSE-MsgGUID: qmbtLZ8tR/iGsOGPvn5eQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795521"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795521"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:14:34 -0800
X-CSE-ConnectionGUID: 5nUo0mwATF2mDxIwHPTHxw==
X-CSE-MsgGUID: sXFuAMNtSiqSKTON8Xq0uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360503"
Received: from enterprise.igk.intel.com ([10.102.20.175])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:33 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-net 1/2] ice: fix info leak of uninitialized stack memory to VFs on reset
Date: Thu, 10 Dec 2026 12:14:09 +0100
Message-ID: <20261210111410.213138-2-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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

ice_notify_vf_reset() and ice_vc_notify_reset() build a struct
virtchnl_pf_event on the stack and only set the event and severity
fields before sending the whole structure to the VF(s) over the mailbox.
The event_data union in between is never written, so 8 bytes of
uninitialized PF kernel stack memory are disclosed to the (possibly
untrusted) VFs on every reset notification.

Zero-initialize the structure so no stale stack data reaches the VFs.

Fixes: 007676b4ac92 ("ice: Add support for VF reset events")
Fixes: 7c710869d64e ("ice: Add handlers for VF netdevice operations")
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_vf_lib.c    | 2 +-
 drivers/net/ethernet/intel/ice/virt/virtchnl.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index b91eec0adf51..67d2910b1950 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -843,7 +843,7 @@ void ice_reset_all_vfs(struct ice_pf *pf)
 static void ice_notify_vf_reset(struct ice_vf *vf)
 {
 	struct ice_hw *hw = &vf->pf->hw;
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	/* Bail out if VF is in disabled state, neither initialized, nor active
 	 * state - otherwise proceed with notifications
diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
index 76f0b4d85dc9..4715618d5035 100644
--- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
+++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
@@ -120,7 +120,7 @@ void ice_vc_notify_link_state(struct ice_pf *pf)
  */
 void ice_vc_notify_reset(struct ice_pf *pf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	if (!ice_has_vfs(pf))
 		return;
-- 
2.47.0

