Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093899;
	b=1Qm0noBIcoIyNpgFliezPdFCP49/G/elKYlic2CuzKNm+LVEVEpGMZVsv98MHidByfqx
	 ToAghyaP2x04LcondjtxSGhCmtGGIjHh1PZwLMsVcPjMQXVPpNl/TXtS+DT1Z/HboKyS8
	 WMO77LUVBMeyO8pgA+VskepYOFf17fXLgVq4yJTFPB42h1UtxGNPGeDUX5zb8762U/eSL
	 cZc8Uk/wTOfVxdWmsbEBtAIaNR3zdZgHdxZUJV9yaZp/cDMdCqIvuKBjiUzlgTcbYD0eD
	 HVMEwIg8ayjYZPoveijVsxBUbMI8MoJ8LXuUjUW0XkfXjMklrULQJkojBbwEKPbjEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/9J6ncyNXVSJlUIfI3XsQZMLk9phiMAIBU6XZ4UCtvE=;
	b=JPZWzRlXt2p3mcnVny5U28jIG9ajfpW4dDn7/owLRE7TtRTm2GW+d9Md0gwbhneTBADI
	 S0mxCbLZh4v2vwAWf+zzH1BA5qsfvYcPoMHyBL7RNM48MVpBZYtkP9R73Jxk7FU71b0fv
	 tlXF3BtYqEWINT7Txvs5icIqj1OjbgD8IKPdzdDVmJTKo8wZu+HEPdd5tqCuNjjqVx8Zs
	 WeH1x1iawp0MCTEntRuIFRKYtyZMLj3YWhBEYLtFogq1z2WmpIEkAjodZe+wC8fyieKZS
	 1CtmlYr6zdo4WGbxMgA4SCwaNUxTA7Q0DIj5PLHNXTI1QeZaGxGPDjAVVQRAwvUCRvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5WCaHK+;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFD7606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5WCaHK+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798093899; x=1829629899;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/9J6ncyNXVSJlUIfI3XsQZMLk9phiMAIBU6XZ4UCtvE=;
  b=j5WCaHK+8zu6qTAIAUUZXjvvfGq2DFwe+XhyNtw0LdGwhj9zQ8Fh8r1U
   E94nVBv/5JcO91QnME5lX4jjnuL1nzpCCCwj5VCLCg7GDXl2dE/ssrH/Q
   DYK+M1HH4ulc4nKrAO2sQuHv6Nv5mprXyNVMiA7GnwXWPMqdQpAr/gvuk
   2HUYukGj9FkzFbAgd6eNBkaHjC63puaNN5vSHXNoKkkZ1iCdwrG8r4Yeb
   6G7B9fyBqXHQzcwDL8BVZoP88co+Lrxs3kj/KAlRi5zlclkzSWVspUyj5
   /KYkWqsTtvU3Nqj43ksH+o0G0aEITBU9n6ACzaAD0HNGewk/xU+4ieY1m
   w==;
X-CSE-ConnectionGUID: od2qH46/T9eHI3o4k17nKA==
X-CSE-MsgGUID: woVQbl4uQhy+R/fnAFM7hA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210571"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210571"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:31:39 -0800
X-CSE-ConnectionGUID: BGwRpgJnRU+2WEhr2nx42Q==
X-CSE-MsgGUID: xdUsx4BuSAGvlJIg/0/YgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="16629525"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:37 -0800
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
Subject: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after reset
Date: Thu, 24 Dec 2026 21:18:54 +0800
Message-Id: <20261224131856.2169324-2-chwee.lin.choong@intel.com>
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

igc_reset() calls reset_hw(), which clears the 1588 timer registers.
igc_ptp_reset() then restores the PHC time, but not TIMINCA.

TIMINCA holds the frequency correction set by igc_ptp_adjfine_i225().
Its value after reset is 0, which means no correction: the PHC keeps
running, but at the raw oscillator rate. It drifts until the PTP servo
corrects it again, so every reset causes a frequency jump. This happens
on interface down/up and on link setting changes with "ethtool -s".

Save the value in adjfine and write it back to TIMINCA in
igc_ptp_reset(). The driver can keep its own copy because only software
sets TIMINCA. Take tmreg_lock in adjfine so it cannot race with the
restore.

At probe, adjfine has not been called yet, so ptp_timinca is 0.
igc_ptp_reset() then writes 0 to TIMINCA. This is the same value the
register has after reset, so the PHC behaves as before this patch.

Tested on I226-LM with phc_ctl from linuxptp v4.4: set the frequency to
+100 ppm, then reset 5 times with "ethtool -s" and 5 times with
interface down/up. Without this patch, the PHC drift against
CLOCK_REALTIME changed by 99.9 ppm after every reset, so the whole
adjustment was lost. With it, the drift changed by less than 0.1 ppm.

Fixes: 5f2958052c58 ("igc: Add basic skeleton for PTP")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc.h     | 1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
index 17f213cc93e4..e427047df771 100644
--- a/drivers/net/ethernet/intel/igc/igc.h
+++ b/drivers/net/ethernet/intel/igc/igc.h
@@ -327,6 +327,7 @@ struct igc_adapter {
 	struct timecounter tc;
 	struct timespec64 prev_ptp_time; /* Pre-reset PTP clock */
 	ktime_t ptp_reset_start; /* Reset time in clock mono */
+	u32 ptp_timinca; /* Last TIMINCA set by adjfine, restored on reset */
 	struct system_time_snapshot snapshot;
 	clockid_t snapshot_clock_id;
 	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index b40aba9ab685..986295323fb5 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -49,6 +49,7 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 	struct igc_adapter *igc = container_of(ptp, struct igc_adapter,
 					       ptp_caps);
 	struct igc_hw *hw = &igc->hw;
+	unsigned long flags;
 	int neg_adj = 0;
 	u64 rate;
 	u32 inca;
@@ -65,7 +66,10 @@ static int igc_ptp_adjfine_i225(struct ptp_clock_info *ptp, long scaled_ppm)
 	if (neg_adj)
 		inca |= ISGN;
 
+	spin_lock_irqsave(&igc->tmreg_lock, flags);
+	igc->ptp_timinca = inca;
 	wr32(IGC_TIMINCA, inca);
+	spin_unlock_irqrestore(&igc->tmreg_lock, flags);
 
 	return 0;
 }
@@ -1329,6 +1333,8 @@ void igc_ptp_reset(struct igc_adapter *adapter)
 
 	switch (adapter->hw.mac.type) {
 	case igc_i225:
+		wr32(IGC_TIMINCA, adapter->ptp_timinca);
+
 		timadj = rd32(IGC_TIMADJ);
 		timadj |= IGC_TIMADJ_ADJUST_METH;
 		wr32(IGC_TIMADJ, timadj);
-- 
2.43.0

