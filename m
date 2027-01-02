Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882842;
	b=ZeonEOn5r6SFxxb1i0lf44ezMrBNjNK0I7lWfQvEuRpbBOPy7akayem3heobRCMdRhCw
	 myzefXmAB194z3143TQZwLvf61YpGm8CsbG/VTXGzYuFGQRogCVLI4nzt1hRlYN3UmLd8
	 YDfPITeIZaMfYqt3r4mOBHTxddse1QOqKqJRupj153Dm0fa9n/hVV0Bq63LBtdcEYb6eT
	 f4kgadB2AKLYQOCkmwrUM2zXwjK2mFQBv95Wwr7J/sJIZCww8eeIb9sQknVDfJVPUi5Fq
	 4PRd40HgCDfwMqw27UuHcjwTsRpbC1HkHIjyP4dOFQlEeGJqq4qxk1VC37qUCkYqGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Agx4dmF1rD0uK9XFrRpcP2T0dRDaVsRZ2enexiteqaA=;
	b=a1ABBAmbIlF0pW7hMeQ89++ZLtwffEozs3FtaWL1/2SW5lbLTR7AF1CqiXRLlFu/XyYP
	 wmn1JStpDyoH+ZZp8WjQxvZMRagXpVjoer+ECOOff6/CdnTHh+eIBGTMDL5eaXvr0y/3A
	 mCNKoiDidjPnzF9I+W6xAGtr3bkNsiX3q+EFGNRcbZJ3xz+w6dz9xUYmxo8BnlizXJHMS
	 9/k1R9DXD80ZrE/msjt2r84xHcrFhfDqZOreUBLFEdFQAqmjBhmmuIvtI0Q88di/YAK1q
	 wEb7ERN81J3AM7UGllJ7PdDdj1xzQxp66ww0AyMMknlPkeGNJTmuHt8NYIiR9gF6vbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dv1vvGWe;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE36606A685
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE36606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dv1vvGWe
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 96D1B240101
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:40:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798882840;
	bh=Agx4dmF1rD0uK9XFrRpcP2T0dRDaVsRZ2enexiteqaA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=dv1vvGWe8nsgMWy0IDi6e9YkGUucrqNEaHxqwPqbFRhBZ1P+rMBJGX2CYfzh2dbmU
	 wCzbZ5F/uRqIBYMsX560NfIEgIqcVZW4GvHQv9xhHz/lJyJgjQpun8dNDrQsimiyeD
	 ZtlO+K5YVvgrVZbsfQDvcJbGDTydjJbzo8RCl81XTiGbiZcdCFklulmRlqGv9FpOvk
	 F1t9meY12ccpyu/Iv3cIbBQIhhhZecGNMTBjNxKb6nUlJAafCljHYJn8dbVWdMlFVC
	 +zTO/weh649PBRifmZXAlev4W4Gavhrlw6fddUCRgCl8h5erFVUo77kXZCm3JGubxj
	 RPJFgytFQQIxQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1bJj0k2kz9rxL;
	Sat,  2 Jan 2027 10:40:37 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>
Subject: [PATCH iwl-net RESEND 1/2] igb: keep the time of the i210 clock over a reset
Date: Sat, 02 Jan 2027 09:40:37 +0000
Message-ID: <20270102094021.2674884-2-nick.hainke@posteo.de>
In-Reply-To: <20270102094021.2674884-1-nick.hainke@posteo.de>
References: <20270102094021.2674884-1-nick.hainke@posteo.de>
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

igb_ptp_reset() sets the clock of an i210 or i211 to the system time
after every reset of the adapter, for example when the MTU or the ring
sizes change, when the interface goes down, or after a Tx hang. A clock
that ptp4l keeps on TAI is 37 s off afterwards.

Read the clock before the hardware is reset and write back that time
plus the time the reset took, as igc does. After a resume and after a
PCI slot reset the clock is treated as lost and restarts at the system
time as before.

On an i210 with the clock set 1000 s ahead of the system time, an MTU
change put it back to the system time. With the patch it was 1 to 4 us
behind where it would have been without the reset, over 30 MTU changes
and three down/up cycles.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: e57b8bdb4833 ("igb: Add 1588 support to I210/I211.")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
The chips that keep the time in a timecounter (82576, 82580, i350,
i354) are reinitialised with the system time in the same place. They
are not changed here, I have none to test.

__igb_resume() and igb_io_slot_reset() mark the clock as lost before
they reset the adapter. The resume path is tested (runtime resume, 3
of 3: clock at the system time afterwards). The slot reset path is
not: I have no way to inject a PCI error on this board.

A clock_settime() or a time step that arrives while the adapter is
being reset is overwritten when the reset ends, as before (then with
the system time).

Test: clock set to CLOCK_REALTIME + 1000 s with phc_ctl, read against
CLOCK_MONOTONIC_RAW before and after "ip link set mtu" (30 runs, 20 of
them with the interface down) or "ip link set down; ip link set up"
(3 runs), with frequency adjustments of 0 and 100000 ppb. The step is
the clock after the reset minus the clock before it, extrapolated at
the rate measured before: -0.9 to -4.2 us with both patches of the
series, -1000 s without them.

 drivers/net/ethernet/intel/igb/igb.h      |  5 +++
 drivers/net/ethernet/intel/igb/igb_main.c |  4 +++
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 41 +++++++++++++++++++++--
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index c49cb94d9ef0..ae852164fcbc 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -652,6 +652,10 @@ struct igb_adapter {
 	u32 tx_hwtstamp_skipped;
 	u32 rx_hwtstamp_cleared;
 	bool pps_sys_wrap_on;
+	struct timespec64 prev_ptp_time;
+	ktime_t ptp_reset_start;
+	bool ptp_time_saved;
+	bool ptp_time_lost;
 
 	struct ptp_pin_desc sdp_config[IGB_N_SDP];
 	struct {
@@ -781,6 +785,7 @@ void igb_set_fw_version(struct igb_adapter *);
 void igb_ptp_init(struct igb_adapter *adapter);
 void igb_ptp_stop(struct igb_adapter *adapter);
 void igb_ptp_reset(struct igb_adapter *adapter);
+void igb_ptp_time_save(struct igb_adapter *adapter);
 void igb_ptp_suspend(struct igb_adapter *adapter);
 void igb_ptp_rx_hang(struct igb_adapter *adapter);
 void igb_ptp_tx_hang(struct igb_adapter *adapter);
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 3ebbedbbb2d1..32c8f1081b30 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2449,6 +2449,8 @@ void igb_reset(struct igb_adapter *adapter)
 		wr32(E1000_VFTE, 0);
 	}
 
+	igb_ptp_time_save(adapter);
+
 	/* Allow time for pending master requests to run */
 	hw->mac.ops.reset_hw(hw);
 	wr32(E1000_WUC, 0);
@@ -9773,6 +9775,7 @@ static int __igb_resume(struct device *dev, bool rpm)
 		return -ENOMEM;
 	}
 
+	adapter->ptp_time_lost = true;
 	igb_reset(adapter);
 
 	/* let the f/w know that the h/w is now under the control of the
@@ -9917,6 +9920,7 @@ static pci_ers_result_t igb_io_slot_reset(struct pci_dev *pdev)
 		 */
 		hw->hw_addr = adapter->io_addr;
 
+		adapter->ptp_time_lost = true;
 		igb_reset(adapter);
 		wr32(E1000_WUS, ~0);
 		result = PCI_ERS_RESULT_RECOVERED;
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index b5adc1d1fe06..5d30267ff33e 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -1484,6 +1484,34 @@ void igb_ptp_stop(struct igb_adapter *adapter)
 	}
 }
 
+/**
+ * igb_ptp_time_save - Read the clock that a reset is about to clear.
+ * @adapter: Board private structure.
+ **/
+void igb_ptp_time_save(struct igb_adapter *adapter)
+{
+	struct e1000_hw *hw = &adapter->hw;
+	unsigned long flags;
+
+	/* After a suspend or a PCI slot reset the clock counts as lost. */
+	if (adapter->ptp_time_lost) {
+		adapter->ptp_time_lost = false;
+		return;
+	}
+
+	if (!(adapter->ptp_flags & IGB_PTP_ENABLED))
+		return;
+
+	if (hw->mac.type != e1000_i210 && hw->mac.type != e1000_i211)
+		return;
+
+	spin_lock_irqsave(&adapter->tmreg_lock, flags);
+	adapter->ptp_reset_start = ktime_get();
+	igb_ptp_read_i210(adapter, &adapter->prev_ptp_time);
+	adapter->ptp_time_saved = true;
+	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+}
+
 /**
  * igb_ptp_reset - Re-enable the adapter for PTP following a reset.
  * @adapter: Board private structure.
@@ -1525,8 +1553,17 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 	/* Re-initialize the timer. */
 	if ((hw->mac.type == e1000_i210) || (hw->mac.type == e1000_i211)) {
 		struct timespec64 ts;
-
-		ktime_get_real_ts64(&ts);
+		ktime_t delta;
+
+		if (adapter->ptp_time_saved) {
+			delta = ktime_sub(ktime_get(),
+					  adapter->ptp_reset_start);
+			ts = adapter->prev_ptp_time;
+			timespec64_add_ns(&ts, ktime_to_ns(delta));
+			adapter->ptp_time_saved = false;
+		} else {
+			ktime_get_real_ts64(&ts);
+		}
 		igb_ptp_write_i210(adapter, &ts);
 	} else {
 		timecounter_init(&adapter->tc, &adapter->cc,
-- 
2.98.0

