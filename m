Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423897;
	b=JM756XR0RJk/lpNjUSJ1PMzTNKVz2ukK8KqO2AfvNuZ3SeGNZyK8fpCN2dSI/2LcdEOz
	 sHGaYnWlQkGUqfBYM/zwNipJ8gBKpz9PAS5Dvi2iUVVhEYWd4tf0ahNyY6x1K0AzBisOV
	 hoN73whkn6JaP6kTOI0rvd3pCBk5+PhxKiuYG7pyC5SicK7tlHYEJKcZT+h/GIGjxh0Jq
	 CiDvOWjr/mGQyYwCAPBPJzAlvenLRsac9qxeO9xuH8nz7rG/DmvjE+C58PnuG6IlRMEsp
	 Xx2mLd83xSmat32ZnPEK0ZsFplzpccNnktGJyCafGY3UYI64WtFSKpNrriHXF/9bXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=upUVeu4VSnTmtn69k0/rjD+0o7p86bBxdR6xeqWyYfI=;
	b=kxjwtVF9hoDzAjFKD1TtVdL5iY6pw/FTk75Zd358MkkW2EeLLZNXUdpt8Z/dhFwOtLnE
	 qRsvAXlxMYQqhPQB/470+HlazZDVALpzDzOZD2h/QbcbPxjTEF/mNkdLIEzpkq2yJm7oP
	 3j7NUyd7AZfBJrl90dccCKAKeZlf0D1tiOuhjMQrdUjfehliHbLcUMKqpOTSONxHvoSIo
	 yQvmBhTius8v+/gJ1Iw1hB/gh9KwtJ1WKxbjomCtlUQ3JreWaMeRD91uwVR0Awg5mFFu+
	 ENBPjZsXrxx+2JsIOk59zOkB5cCU9AXeVynOAaNwHDemSnfMggNfx9NQw6XRr7XfFBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bVV/5Vv4";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B232F606A330
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B232F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVV/5Vv4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796423897; x=1827959897;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=upUVeu4VSnTmtn69k0/rjD+0o7p86bBxdR6xeqWyYfI=;
  b=bVV/5Vv4WP/QsWUU+zGKsU50I1WhqUjMjHUhxTx6essLLijIYeXoEVuC
   g2LKnr8IJD+pndH+22+RMiWZ/6eySldBknnNMOKGE0pV+lb+tMdbTiEYc
   D/RuCtYmXPPSIjrDZLzhOUOSr+DSoxZDVb1X+rcIDo72IRZIsozHwFCZb
   eH07Kh2sG25kdjwrxmS8KCCh3ZlOBC8Yq0uqeT7vjjjm4aFXRg+0BcSWG
   fgwZw1Hc+sPDciRxYEJmGa2miPqQ7mb8VIziw7pWNc+b8SyJyzz8JmZFi
   mMBiGnIYH5e54oDE79kwXP6d/eMhvioycPC+ET1y/T7udrpEiT7OzbLXF
   Q==;
X-CSE-ConnectionGUID: hJtLK+EjRlqwgbmZq3SX9g==
X-CSE-MsgGUID: ja4J+DMiQW6+/qWr+L2Zjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5316099"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5316099"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 14:38:14 -0800
X-CSE-ConnectionGUID: nu27SmmhSC+2Z3F1VDjTIA==
X-CSE-MsgGUID: EE7WGVrFTMuT2HAghac/Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13966836"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa008.jf.intel.com with ESMTP; 04 Dec 2026 14:38:14 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Jacob Keller <jacob.e.keller@intel.com>,
	anthony.l.nguyen@intel.com,
	jedrzej.jagielski@intel.com,
	aleksandr.loktionov@intel.com,
	adiyenga@cisco.com,
	richardcochran@gmail.com,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	Alexander Nowlin <alexander.nowlin@intel.com>
Subject: [PATCH net-next 2/5] ixgbe: use ktime_get_real_ns() in ixgbe_ptp_reset()
Date: Fri,  4 Dec 2026 14:38:02 -0800
Message-ID: <20261204223807.3920143-3-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261204223807.3920143-1-anthony.l.nguyen@intel.com>
References: <20261204223807.3920143-1-anthony.l.nguyen@intel.com>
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

From: Jacob Keller <jacob.e.keller@intel.com>

Replace ktime_to_ns(ktime_get_real()) with the direct equivalent
ktime_get_real_ns() in ixgbe_ptp_reset().  Using the combined helper
avoids the unnecessary intermediate ktime_t variable and makes the
intent clearer.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Marcin Szycik <marcin.szycik@linux.intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
index 6885d2343c48..a7d1635d4563 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
@@ -1347,7 +1347,7 @@ void ixgbe_ptp_reset(struct ixgbe_adapter *adapter)
 
 	spin_lock_irqsave(&adapter->tmreg_lock, flags);
 	timecounter_init(&adapter->hw_tc, &adapter->hw_cc,
-			 ktime_to_ns(ktime_get_real()));
+			 ktime_get_real_ns());
 	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 
 	adapter->last_overflow_check = jiffies;
-- 
2.47.1

