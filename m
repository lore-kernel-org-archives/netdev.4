Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257381;
	b=N3tDdraz1nGQ5hYu5QqIauGLLqulBoAbanFVarTu3KP2ZYogAki6jUJV+2rYZulWLBOy
	 pQFX7jHehYdixmE+GBsyGjJzDfFzwzWtE7f2Ve7gyI7ZwL72aDHzBwq44m1TOhfjbT7T7
	 2B9tWvW3Ar3rLwL7JnygYBa0+uoFfhf4izmdI0JuhFS9bka5KySlQwUi9RapseCzLiRRL
	 GvYDkNVimSIQFnVxS6YbV2OVqgW+sv171e1rEbBwVh/mUIa1BRtxee2V0FbBDWwgXGvgO
	 J3mt44QOvEveAWN4uPAk1ZRgpqwqa9+OkcaNxYYNiK7fLfbWF+PQYH9T3/0DggUrgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DpW+UHck6PONOH3CXZ3ODvDbls1n6ErNYO+E+KmllQI=;
	b=nZnFyDtZSY9wMoO557UsqWoTVQnKhtd70Uc781gDdys65LTE5mecagyxjxy1grHmwbF6
	 YWdBd3tfUdxm3wmFft+euP/r5Rb6RECHN/XX/Iwx4BWPx4na2/vo9kW0Fn+69Vp6WMxqe
	 2oK7gt/4dCgqhvJV4o6rVmNsMbOdLSEBrR7/QXbUCVMJP3Tw73qq0huzjmwrp5dusyk8h
	 l471gcQyUsn5z6Vk0ncMp++Ysqk4Mz5KWQG4jSSRE7TQOvlsIlZDcdL0FjeyMg0OqRUwm
	 iB3H6WCO5Dr2rMop/QAtL7TejhnLoICs5AtQNIkSOEIYEbvHsVvcA3dQg/AmhXlDPXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XVe1pl6c;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99937606A337
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99937606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XVe1pl6c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796257380; x=1827793380;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DpW+UHck6PONOH3CXZ3ODvDbls1n6ErNYO+E+KmllQI=;
  b=XVe1pl6cejL242K3yLXHlJgdbfN4p/E6jNSf10Tm+AYrQdwQXbIqb0Zq
   mDaKyU1CbCW58oPkoP8awDzJacAdkDF/40z2KJIJA+3m1k/GkNupRuzsB
   fUZ/CiLe311qRR82Xob0L76WwPgY1Mcs2f051KxutQt9ZRGOJ7rw9jzsy
   K1++nTMQ5AJ/nhFaZgV4djftRGnr/JJ805ldS5EZJzBwK+rdbjL8fdOo7
   c5Yh+bdeDCYan45BvaUAx4ZyBgD4hEtfg46fFyTGKGbP1GlY6wFgwB3BF
   fN0q+wDr8uW7Ku4kN3LCSrGaP6+BON8sF2iQvMFOBd3/bI2Tf+Cdc9f0T
   Q==;
X-CSE-ConnectionGUID: u9wAxVDhQFeum7mMyrjU3g==
X-CSE-MsgGUID: htfzLGLHQJCtDEsZvMEs7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110488"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110488"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:22:58 -0800
X-CSE-ConnectionGUID: GnE3912eT7ypxzJHclw2HA==
X-CSE-MsgGUID: 7A+bKlloTt2ZEeBam80KLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13481391"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 16:22:58 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Marcin Szycik <marcin.szycik@intel.com>,
	anthony.l.nguyen@intel.com,
	arkadiusz.kubalewski@intel.com,
	poros@redhat.com,
	david.m.ertman@intel.com,
	przemyslaw.kitszel@intel.com,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Joe Damato <joe@dama.to>,
	Patryk Holda <patryk.holda@intel.com>
Subject: [PATCH net-next 4/4] ice: remove excessive memory allocation in ice_create_lag_recipe()
Date: Wed,  2 Dec 2026 16:22:46 -0800
Message-ID: <20261203002248.348492-5-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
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

From: Marcin Szycik <marcin.szycik@intel.com>

For some reason ice_create_lag_recipe() allocates an array of 64
struct ice_aqc_recipe_data_elem elements, while it only needs one (1).
Fix it, while also using kzalloc_obj().

Signed-off-by: Marcin Szycik <marcin.szycik@intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Joe Damato <joe@dama.to>
Tested-by: Patryk Holda <patryk.holda@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_lag.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c b/drivers/net/ethernet/intel/ice/ice_lag.c
index 08a17ded0ad5..1d176b371927 100644
--- a/drivers/net/ethernet/intel/ice/ice_lag.c
+++ b/drivers/net/ethernet/intel/ice/ice_lag.c
@@ -2418,11 +2418,11 @@ static int ice_create_lag_recipe(struct ice_hw *hw, u16 *rid,
 	if (err)
 		return err;
 
-	new_rcp = kzalloc(ICE_RECIPE_LEN * ICE_MAX_NUM_RECIPES, GFP_KERNEL);
+	new_rcp = kzalloc_obj(*new_rcp, GFP_KERNEL);
 	if (!new_rcp)
 		return -ENOMEM;
 
-	memcpy(new_rcp, base_recipe, ICE_RECIPE_LEN);
+	memcpy(new_rcp, base_recipe, sizeof(*new_rcp));
 	new_rcp->content.act_ctrl_fwd_priority = prio;
 	new_rcp->content.rid = *rid | ICE_AQ_RECIPE_ID_IS_ROOT;
 	new_rcp->recipe_indx = *rid;
-- 
2.47.1

