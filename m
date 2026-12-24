Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093903;
	b=gyYrqMlTT838oAu47tqHxFOSq0rfGKOFRYOR2wTjtK0NntfFeKO7lo8VSCSScXfqQ5PH
	 3JKT2Gx1kzXNRg3e5lhXAYXs2utY33bsvJRPN/EP1bd1bu/mxycTlKFl8uO6l6yHySIgI
	 rZjj2dl+JnKj7XdVRZEGBMBMx2ZJJOvBZ6hXX6oTgtHM348O/9pQrgLUa0m8RqN1VJOe4
	 nt0NzEh8j7utOWphCZcCDK+ElXzv+YqUdlxsoSRYtVrY4pkQrUjpXNTtzA7l/RvQgraik
	 JGiWZS4v4aEIveuNS6FrTraD6HGOP6wJT82z/fg9J3AxixqEfDXSDirmJ8Rvz958/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093903;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xigxNlJtq0cF6FcDU+Qc2nGeHqh98LZKZtt08BG7gAM=;
	b=poJLkqmuAJFAc/EJFJI0nsJ67IfhQWQ01hGG7UyexQ7ogHKMpkQ3cccpACgLU0oyIYDQ
	 +bQpqXafkmSgqUWfBC6JM0ZYwocnPwIFkxzkxGVXOfhl0Nd9BL//HNSzWmyfBNcxBZvno
	 RgeZiNOnAY+NtS+8mHy6kSSSKB3JU3DAB0Ei+FBSn4sN0PDaaHjohf2XzJIz/csybUxrE
	 85MTLIKYJ8IMbM1RSWTYuoE1n/SMNtE+SaElup+br1X7gs+dM6o+po4ehMWyPUM+gACUb
	 w2IiuqzLht5nszE7P0RMdIgvDP0EzrQ7vHvnDuFA0w0rDqIOXtACFlt/7raFu2h5q8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OMEb2Rpt;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CE1606A333
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CE1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OMEb2Rpt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798093903; x=1829629903;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xigxNlJtq0cF6FcDU+Qc2nGeHqh98LZKZtt08BG7gAM=;
  b=OMEb2Rptk37sqdd/d1Bd4SiXC1rGxz4ufp1QICqnU4wBqFONgFC8LhtA
   jm+8eF2yzZR50cBqzF7yZNOxntttLapGnwQeDg4FEHwRaHE+fZFkmA23y
   CXNNUB9j6FRMJhlYB40XYaR4YLIvwk6pOVvAapclpVTqyv+t9LqaXqSYq
   sWOCQOLeTMfBJBojFr0VZIRxKJjECAEmt/WSVzJBf4tr+H8WKcq3T2orX
   tOCzRsRdHVyq1rTtQ7oOrp3YwF3z8rXK/r7vwpqB4Lzbne1hMCii0fX5h
   jkwgR6bjItteGJOhcqJYBFRjon+kCCVfuJOIb7MLeTzY3utgG/k5GQ12H
   Q==;
X-CSE-ConnectionGUID: At+QsrRwT3aFvW/PH7FxoQ==
X-CSE-MsgGUID: MXzlAb6gSkONQhO/vU76aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7210603"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7210603"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 22:31:42 -0800
X-CSE-ConnectionGUID: CZMu5d7ySZOOk8nPNa69PQ==
X-CSE-MsgGUID: YQ8xz9JTTU+QXnbtG13PCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="16629529"
Received: from p16hl02mmohdarb.png.intel.com ([10.107.255.50])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 22:31:39 -0800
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
Subject: [PATCH iwl-net 2/3] igc: return -EBUSY from getcrosststamp during a reset
Date: Thu, 24 Dec 2026 21:18:55 +0800
Message-Id: <20261224131856.2169324-3-chwee.lin.choong@intel.com>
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

During an adapter reset, the driver stops PTM and reset_hw() clears
SYSTIM. Both stay invalid until igc_ptp_reset() restores them.

If PTP_SYS_OFFSET_PRECISE is called in this window, the PTM read times
out and returns -ETIMEDOUT. phc2sys then reports:

  phc2sys: ioctl PTP_SYS_OFFSET_PRECISE: Connection timed out

and exits. This happens on interface down/up and on link setting
changes with "ethtool -s".

Add the ptp_blocked flag. Set it when PTM is stopped and before
reset_hw(). Clear it in igc_ptp_reset() after the time is restored.
While it is set, getcrosststamp() returns -EBUSY, and phc2sys skips
the sample and continues:

  phc2sys: ioctl PTP_SYS_OFFSET_PRECISE: Device or resource busy

The flag is set and cleared with both ptm_lock and tmreg_lock held, so
it can be read under either lock. getcrosststamp() reads it under
ptm_lock. tmreg_lock lets the other PHC callbacks check it in the next
patch.

The flag also stays set while the device is runtime suspended, so
getcrosststamp() returns -EBUSY until the device resumes.

Tested on I226-LM with linuxptp v4.4 and runtime PM disabled, 9 runs of
interface down/up and "ethtool -s". Without this patch, phc2sys exited
in 7 runs. With it, phc2sys kept running in all 9 and logged -EBUSY
where it previously timed out.

Fixes: a90ec8483732 ("igc: Add support for PTP getcrosststamp()")
Signed-off-by: Chwee-Lin Choong <chwee.lin.choong@intel.com>
---
 drivers/net/ethernet/intel/igc/igc.h      |  5 ++++
 drivers/net/ethernet/intel/igc/igc_main.c |  1 +
 drivers/net/ethernet/intel/igc/igc_ptp.c  | 34 +++++++++++++++++++++++
 3 files changed, 40 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc.h b/drivers/net/ethernet/intel/igc/igc.h
index e427047df771..04dc0a3b79a1 100644
--- a/drivers/net/ethernet/intel/igc/igc.h
+++ b/drivers/net/ethernet/intel/igc/igc.h
@@ -331,6 +331,10 @@ struct igc_adapter {
 	struct system_time_snapshot snapshot;
 	clockid_t snapshot_clock_id;
 	struct mutex ptm_lock; /* Only allow one PTM transaction at a time */
+	/* PHC unusable; written under ptm_lock and tmreg_lock,
+	 * read under either
+	 */
+	bool ptp_blocked;
 
 	char fw_version[32];
 
@@ -776,6 +780,7 @@ int igc_enable_empty_addr_recv(struct igc_adapter *adapter);
 struct igc_ring *igc_get_tx_ring(struct igc_adapter *adapter, int cpu);
 void igc_flush_tx_descriptors(struct igc_ring *ring);
 void igc_ptp_init(struct igc_adapter *adapter);
+void igc_ptp_prepare_reset(struct igc_adapter *adapter);
 void igc_ptp_reset(struct igc_adapter *adapter);
 void igc_ptp_suspend(struct igc_adapter *adapter);
 void igc_ptp_stop(struct igc_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..e0b5add374ea 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -102,6 +102,7 @@ void igc_reset(struct igc_adapter *adapter)
 	fc->send_xon = 1;
 	fc->current_mode = fc->requested_mode;
 
+	igc_ptp_prepare_reset(adapter);
 	hw->mac.ops.reset_hw(hw);
 
 	if (hw->mac.ops.init_hw(hw))
diff --git a/drivers/net/ethernet/intel/igc/igc_ptp.c b/drivers/net/ethernet/intel/igc/igc_ptp.c
index 986295323fb5..35eb30f2b4c8 100644
--- a/drivers/net/ethernet/intel/igc/igc_ptp.c
+++ b/drivers/net/ethernet/intel/igc/igc_ptp.c
@@ -1107,10 +1107,17 @@ static int igc_ptp_getcrosststamp(struct ptp_clock_info *ptp,
 	/* This blocks until any in progress PTM transactions complete */
 	mutex_lock(&adapter->ptm_lock);
 
+	/* Let the caller retry until igc_ptp_reset() has restored the PHC */
+	if (adapter->ptp_blocked) {
+		ret = -EBUSY;
+		goto unlock;
+	}
+
 	adapter->snapshot_clock_id = cts->clock_id;
 
 	ret = get_device_system_crosststamp(igc_phc_get_syncdevicetime,
 					    adapter, &adapter->snapshot, cts);
+unlock:
 	mutex_unlock(&adapter->ptm_lock);
 
 	return ret;
@@ -1256,6 +1263,7 @@ static void igc_ptp_time_restore(struct igc_adapter *adapter)
 static void igc_ptm_stop(struct igc_adapter *adapter)
 {
 	struct igc_hw *hw = &adapter->hw;
+	unsigned long flags;
 	u32 ctrl;
 
 	mutex_lock(&adapter->ptm_lock);
@@ -1263,6 +1271,10 @@ static void igc_ptm_stop(struct igc_adapter *adapter)
 	ctrl &= ~IGC_PTM_CTRL_EN;
 
 	wr32(IGC_PTM_CTRL, ctrl);
+	/* PTM stays off until igc_ptp_reset() re-enables it */
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_blocked = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 	mutex_unlock(&adapter->ptm_lock);
 }
 
@@ -1308,6 +1320,27 @@ void igc_ptp_stop(struct igc_adapter *adapter)
 	mutex_destroy(&adapter->ptm_lock);
 }
 
+/**
+ * igc_ptp_prepare_reset - Mark the PHC unusable before a device reset
+ * @adapter: Board private structure
+ *
+ * reset_hw() clears SYSTIM and stops PTM, so mark the PHC unusable until
+ * igc_ptp_reset() has restored them.
+ */
+void igc_ptp_prepare_reset(struct igc_adapter *adapter)
+{
+	unsigned long flags;
+
+	if (!(adapter->ptp_flags & IGC_PTP_ENABLED))
+		return;
+
+	mutex_lock(&adapter->ptm_lock);
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_blocked = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+	mutex_unlock(&adapter->ptm_lock);
+}
+
 /**
  * igc_ptp_reset - Re-enable the adapter for PTP following a reset.
  * @adapter: Board private structure.
@@ -1386,6 +1419,7 @@ void igc_ptp_reset(struct igc_adapter *adapter)
 				 ktime_to_ns(ktime_get_real()));
 	}
 out:
+	adapter->ptp_blocked = false;
 	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 
 	mutex_unlock(&adapter->ptm_lock);
-- 
2.43.0

