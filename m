Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093905;
	b=Q1IJnZF5ejYJFqc2JTw6QwvM6iYWObQhhqTlujuKq9wWjZHomqAC7gxqN7Qna8DH8VVR
	 /7Tn7QCBVNXnVxhaZRRGILPEiIJKzFj2Z5vp3xD94f2nAPGkXm9s+1FLTve8KzHfJlKZY
	 FOUGBFn4g1xs2MiNlJ1GZmvP6KmYKdjn4J4xtL4IrFQwUleJmGLebDGJBZSx2i61tE818
	 5fyl9c49giy+sOQBeIc3oDQoeo65n2dWMUZbJMpwpdD4cuQ3Wf4rGtiDyCr0eu+KxQQJ9
	 9H+mRXlBJUaHfaJrrvUvuKFl7s8mtg4PHLJiPpbfrBekawTi0bZfeNUVePSX0EWD+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e0wQ9zwHgK7fCQG+27jD5M9DYdZiK/o5aje4g6XWoxk=;
	b=PmYJ6MMKy9veIeW1AXwRnQjT7y9SdP9huEp0KYYQ6DiNjK75bYKiOtyVylV3dZnLMWmv
	 bf6QogJFgYY83NUeG8rAxibFD4czYr7KyOgUSBA73KNp9TH79Jl3xFyekv90MckxYEnao
	 8fOdXNU9PLBiJulPyvwpJfbdnIRPjvL+2FpjEUZzTA8+KWO4CavmQ0taKpeGsN1evsrpr
	 Q10inBIdGJpQcewa/piKwkau8KWcg6i5NV0Uf+E7Rdvv7oBPSx/zCvcwC9t2rmUYmvrjy
	 MCsJx6RYS3ilepM6SzCC3AdOAGsbo0z+YyH3uzs7c1j9+sObnluEBlvhFRHb81AA/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nbxwXmHQ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE88606A334
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FE88606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nbxwXmHQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798093905; x=1829629905;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=e0wQ9zwHgK7fCQG+27jD5M9DYdZiK/o5aje4g6XWoxk=;
  b=nbxwXmHQe3Kk3DWVl32+decbfWcEdsS3w2nYsamEdTyn0PL7pM6Dt3gu
   aZ+EWJTEvgZa1QnrJ6iTgjYaiXt3X5wNS1Kps1kIwEksZ80qknQVeVmCX
   KFLF8A8zCcpdce5YeZ1brVDe9ywJUFlOIJCXOZxHQhm72LOKJkA1ntIes
   43GpCJidAD+LHEVwzM9vr5mNb8aargpy5+9vOxHh9JTfvC05nbIBNA/oC
   HMgvRkrUc9eEdFAN69iPenbF69xUZ7w2pmHmcEUbPzNI6lZwsTbs88+tZ
   WB8D+9+q0Cf4kt3tAfe34r/azbQ/O/8aDrO+1qnrrPhicC6ksQRURC9ad
   A==;
X-CSE-ConnectionGUID: UWyDf6CUTQS99kWzmzeIgg==
X-CSE-MsgGUID: ZvtyuZUuTRaDFSf+Lywu1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210631"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210631"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:31:45 -0800
X-CSE-ConnectionGUID: DIUHjllnRr+IeZ7ZV5l8uQ==
X-CSE-MsgGUID: ACd4lNfjS26murFKGnr9Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="16629533"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:42 -0800
From: Chwee-Lin Choong <chwee.lin.choong@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH iwl-net 3/3] igc: block PHC access while the clock is unusable
Date: Thu, 24 Dec 2026 21:18:56 +0800
Message-Id: <20261224131856.2169324-4-chwee.lin.choong@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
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

ptp_blocked is set during a reset and while the device is runtime
suspended, but so far only getcrosststamp() checks it. The other PHC
callbacks still access the hardware. During a reset they read or write
a cleared SYSTIM. While the device is runtime suspended, register reads
return all-ones: gettimex64() returns 4294967295.4294967295 as the
time, and igc_rd32() detaches the netdev until the driver is reloaded:

  igc 0000:55:00.0 enp85s0: PCIe link lost, device now detached

Make gettimex64(), getcyclesx64(), adjtime(), settime64() and enable()
return -EBUSY while ptp_blocked is set. adjfine() still stores the new
value but skips the register write; igc_ptp_reset() applies it later.

These callbacks check the flag under tmreg_lock. getcyclesx64() only
took free_timer_lock, so it now takes tmreg_lock as well.

Tested on I226-LM: with the interface down until the device was
runtime suspended, "phc_ctl /dev/ptp0 get" detached the netdev
without this patch, as shown above. With this patch, clock_gettime()
on the PHC fails with -EBUSY and the netdev is not detached.

Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc_ptp.c | 43 ++++++++++++++++++++++--
 1 file changed, 40 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index 35eb30f2b4c8..a5d037b9d117 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -68,7 +68,9 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 	igc->ptp_timinca = inca;
-	wr32(IGC_TIMINCA, inca);
+	/* Otherwise igc_ptp_reset() applies it once the PHC is usable */
+	if (!igc->ptp_blocked)
+		wr32(IGC_TIMINCA, inca);
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
@@ -83,6 +85,11 @@ static int igc_ptp_adjtime_i225(struct ptp_clock_info *ptp, s64 delta)
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igc_ptp_read(igc, &now);
 	now = timespec64_add(now, then);
 	igc_ptp_write_i225(igc, (const struct timespec64 *)&now);
@@ -103,6 +110,11 @@ static int igc_ptp_gettimex64_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML);
 	ts->tv_sec = rd32(IGC_SYSTIMH);
@@ -122,6 +134,11 @@ static int igc_ptp_settime_i225(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igc->tmreg_lock, flags);
 
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igc_ptp_write_i225(igc, ts);
 
 	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
@@ -281,6 +298,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 			tsim_mask = IGC_TSICR_AUTT0;
 		}
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(IGC_TSAUXC);
 		tsim = rd32(IGC_TSIM);
 		if (on) {
@@ -338,6 +359,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 			freqout = IGC_FREQOUT0;
 		}
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(IGC_TSAUXC);
 		tsim = rd32(IGC_TSIM);
 		if (rq->perout.index == 1) {
@@ -391,6 +416,10 @@ static int igc_ptp_feature_enable_i225(struct ptp_clock_info *ptp,
 
 	case PTP_CLK_REQ_PPS:
 		spin_lock_irqsave(&igc->tmreg_lock, flags);
+		if (igc->ptp_blocked) {
+			spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsim = rd32(IGC_TSIM);
 		if (on)
 			tsim |= IGC_TSICR_SYS_WRAP;
@@ -1131,14 +1160,22 @@ static int igc_ptp_getcyclesx64(struct ptp_clock_info *ptp,
 	struct igc_hw *hw = &igc->hw;
 	unsigned long flags;
 
-	spin_lock_irqsave(&igc->free_timer_lock, flags);
+	spin_lock_irqsave(&igc->tmreg_lock, flags);
+
+	if (igc->ptp_blocked) {
+		spin_unlock_irqrestore(&igc->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
+	spin_lock(&igc->free_timer_lock);
 
 	ptp_read_system_prets(sts);
 	ts->tv_nsec = rd32(IGC_SYSTIML_1);
 	ts->tv_sec = rd32(IGC_SYSTIMH_1);
 	ptp_read_system_postts(sts);
 
-	spin_unlock_irqrestore(&igc->free_timer_lock, flags);
+	spin_unlock(&igc->free_timer_lock);
+	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
 }
-- 
2.43.0

