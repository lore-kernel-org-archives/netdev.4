Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849319;
	b=OEP1buUHKaFaMhfW+gYraoemYR9ouWJa358oMqOs7dEmy9P4YqCfkWGCrdMZ9uAOWwQr
	 6lZ5gDXrBNikJhFUQ/E4J9ZeKToHwxyTiISNPZIRTtbXRUDfNLBf/3Rv8bY0G2aJHmhGO
	 KIxfJQoVd5xhWXckcy32XsxxeHzKpcHQeVBNl5W2BlrbBZtf74wUPgFFYsUcPvyNX+ga/
	 2qpOetGhqcZVfI4IRuox55PxOXTCbTuw3eMl9j//cfBsnOZOwUo9VVXeSSV9brlkQJtkP
	 s+51qCmQ+Q26zdCDRlUdiPt3/wki0EdtrbjoEj557KAPMRuGOfvOoBERAPWFysPW8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=mKwGr4pyaJTU+dUiiqZRVuo8oxyPOMIapjeCcNubt8U=;
	b=DcGm2AxcfMHbKRylAtn2q0uclbGS4DssIn/9MEIh9wSuQvJP1qCIV92pPWVj+DQnEhXw
	 +sWQ0C1u6X4V6H0QnHCLmmo8LHQFyyVBzET8eGz47OBeTBPIa7oDCkhZwgdiRaX3hdlUr
	 /lDycdUdNRni22mLXVPdwLPEEVlMMC6T0SvrPZtGqNhqkk8dTan2sTUir95DRhDpWT7vt
	 3YykHeb64MaAqYazAIlaFWwNQSNIGZntcxPF9PecYEjwbK9nU+f6IkqvWHIDN93DlQXoF
	 bQxE9CBP3kBRdlw5bIMbYp6VrJLeNGGnpZ4Xa7acTKqojYMva1jHCizoIeQB0O8WjdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=CYK1B9eN;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6C8606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 00:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=CYK1B9eN
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 006CB240101
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 01:21:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798849316;
	bh=mKwGr4pyaJTU+dUiiqZRVuo8oxyPOMIapjeCcNubt8U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=CYK1B9eN3Rj0eUGchiedP1+LAbxSH0sQkwuJgXdwUMPvAJY4F6/V/LBUu/cHz54FI
	 PVpxtXm7mH1RhrZWPFNqdkedDRZTn2KH7cIBQ0AB7AAj3Kc0KUIA3sRxa67SL1XUjx
	 VmoiipyftjH5bIaiADhWH0V2fO7aispdsYuz4sCBrlL9enk9kaQlRClUmLTrnk85FW
	 ejgtzXkWgEHngTaRbzBGYzt7zjoBz1WWuFm6wpwKNuK8L8Fsjuy0nCRtGZ8u2Hurqw
	 cvpl8oY4vqfSJUK0OHbEedaGvPuyRWsk+A5oALslu0WdZDGgVoOA7IQuKofjAUQxuC
	 Plnrk/3UXn3eA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1Lvy4g2rz9rxG;
	Sat,  2 Jan 2027 01:21:50 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Chwee-Lin Choong <chwee.lin.choong@intel.com>
Subject: [PATCH iwl-net] igb: return -EBUSY from the PHC while the port is suspended
Date: Sat, 02 Jan 2027 00:21:51 +0000
Message-ID: <20270102002126.1647354-1-nick.hainke@posteo.de>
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

A port without link is runtime suspended when power/control is "auto",
but its PHC stays registered. clock_gettime() on it then reads a device
in D3hot and returns 4294967295.4294967295:

  igb 0000:03:00.0 enp3s0: PCIe link lost

igb_rd32() takes the all-ones value for a removed device and clears
hw->hw_addr. A resume does not restore the pointer. Binding the driver
again does.

Set a flag in __igb_shutdown(), clear it in igb_ptp_reset(), and in
between return -EBUSY from the gettimex64, settime64, adjtime and
enable callbacks. adjfine does not read the device and stays as it is.

Found while testing the PHC over resets on an i210. With the patch
the read fails with EBUSY and the registers read fine after the resume.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: 7ebae8177e61 ("igb: offer a PTP Hardware Clock instead of the timecompare method")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an i210 (8086:157b) on ath-next 6c17058df513 (7.4-rc6) plus
this patch. The port has no link and power/control is "auto", so it
suspends after about five seconds. On the suspended port clock_gettime(),
clock_settime() and clock_adjtime() with an offset fail with EBUSY
(the last one already at the read the PTP core does first). After the
resume the PHC and the STATUS register read as before; the port has no
cable, so no traffic was tried. A reader in a loop over 30 suspend and
resume cycles got 2471851 times and 334381 times EBUSY, nothing else.
The 82576 and 82580 callbacks get the same check but did not run, I
have no such adapter.

adjfine still writes TIMINCA into the suspended device. +100 ppm
requested while suspended returns 0, and the rate is unchanged after
the resume. With "igb: keep the i210 clock over a reset" of 1 Jan
under this patch the rate goes from -6.0 to +94.0 ppm against
CLOCK_MONOTONIC_RAW. The two apply in either order. Skipping the write
needs the value that series stores; I can send that on top.
https://lore.kernel.org/r/20270101120406.77840-1-nick.hainke@posteo.de

The flag is not set in igb_ptp_suspend(), because igb_ptp_stop() calls
that too, and ptp_clock_unregister() then has to switch PPS and EXTTS
off on the hardware. Unbinding the driver from the awake port with PPS
on, the enable callback returns 0.

The same is proposed for igc in "igc: block PHC access while the clock
is unusable":
https://lore.kernel.org/r/20261224131856.2169324-4-chwee.lin.choong@intel.com

 drivers/net/ethernet/intel/igb/igb.h      |  1 +
 drivers/net/ethernet/intel/igb/igb_main.c |  8 ++++
 drivers/net/ethernet/intel/igb/igb_ptp.c  | 57 +++++++++++++++++++++++
 3 files changed, 66 insertions(+)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index c49cb94d9ef0..729315db7166 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -646,6 +646,7 @@ struct igb_adapter {
 	unsigned long last_rx_timestamp;
 	unsigned int ptp_flags;
 	spinlock_t tmreg_lock;
+	bool ptp_blocked;
 	struct cyclecounter cc;
 	struct timecounter tc;
 	u32 tx_hwtstamp_timeouts;
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 3ebbedbbb2d1..7b8420389acb 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -9648,6 +9648,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	struct e1000_hw *hw = &adapter->hw;
 	u32 ctrl, rctl, status;
 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
+	unsigned long flags;
 	bool wake;
 
 	rtnl_lock();
@@ -9658,6 +9659,13 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 
 	igb_ptp_suspend(adapter);
 
+	/* The PHC registers are out of reach until igb_ptp_reset() */
+	if (adapter->ptp_flags & IGB_PTP_ENABLED) {
+		spin_lock_irqsave(&adapter->tmreg_lock, flags);
+		adapter->ptp_blocked = true;
+		spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
+	}
+
 	igb_clear_interrupt_scheme(adapter);
 	rtnl_unlock();
 
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index b5adc1d1fe06..96faf6e6525f 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -232,6 +232,12 @@ static int igb_ptp_adjtime_82576(struct ptp_clock_info *ptp, s64 delta)
 	unsigned long flags;
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
+
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	timecounter_adjtime(&igb->tc, delta);
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
 
@@ -247,6 +253,11 @@ static int igb_ptp_adjtime_i210(struct ptp_clock_info *ptp, s64 delta)
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igb_ptp_read_i210(igb, &now);
 	now = timespec64_add(now, then);
 	igb_ptp_write_i210(igb, (const struct timespec64 *)&now);
@@ -269,6 +280,11 @@ static int igb_ptp_gettimex_82576(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	ptp_read_system_prets(sts);
 	lo = rd32(E1000_SYSTIML);
 	ptp_read_system_postts(sts);
@@ -296,6 +312,11 @@ static int igb_ptp_gettimex_82580(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	ptp_read_system_prets(sts);
 	rd32(E1000_SYSTIMR);
 	ptp_read_system_postts(sts);
@@ -322,6 +343,11 @@ static int igb_ptp_gettimex_i210(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	ptp_read_system_prets(sts);
 	rd32(E1000_SYSTIMR);
 	ptp_read_system_postts(sts);
@@ -345,6 +371,11 @@ static int igb_ptp_settime_82576(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	timecounter_init(&igb->tc, &igb->cc, ns);
 
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
@@ -361,6 +392,11 @@ static int igb_ptp_settime_i210(struct ptp_clock_info *ptp,
 
 	spin_lock_irqsave(&igb->tmreg_lock, flags);
 
+	if (igb->ptp_blocked) {
+		spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+		return -EBUSY;
+	}
+
 	igb_ptp_write_i210(igb, ts);
 
 	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
@@ -522,6 +558,10 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 			tsim_mask = TSINTR_AUTT0;
 		}
 		spin_lock_irqsave(&igb->tmreg_lock, flags);
+		if (igb->ptp_blocked) {
+			spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(E1000_TSAUXC);
 		tsim = rd32(E1000_TSIM);
 		if (on) {
@@ -567,6 +607,10 @@ static int igb_ptp_feature_enable_82580(struct ptp_clock_info *ptp,
 			trgttimh = E1000_TRGTTIMH0;
 		}
 		spin_lock_irqsave(&igb->tmreg_lock, flags);
+		if (igb->ptp_blocked) {
+			spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(E1000_TSAUXC);
 		tsim = rd32(E1000_TSIM);
 		if (rq->perout.index == 1) {
@@ -671,6 +715,10 @@ static int igb_ptp_feature_enable_i210(struct ptp_clock_info *ptp,
 			tsim_mask = TSINTR_AUTT0;
 		}
 		spin_lock_irqsave(&igb->tmreg_lock, flags);
+		if (igb->ptp_blocked) {
+			spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(E1000_TSAUXC);
 		tsim = rd32(E1000_TSIM);
 		if (on) {
@@ -732,6 +780,10 @@ static int igb_ptp_feature_enable_i210(struct ptp_clock_info *ptp,
 			freqout = E1000_FREQOUT0;
 		}
 		spin_lock_irqsave(&igb->tmreg_lock, flags);
+		if (igb->ptp_blocked) {
+			spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsauxc = rd32(E1000_TSAUXC);
 		tsim = rd32(E1000_TSIM);
 		if (rq->perout.index == 1) {
@@ -762,6 +814,10 @@ static int igb_ptp_feature_enable_i210(struct ptp_clock_info *ptp,
 
 	case PTP_CLK_REQ_PPS:
 		spin_lock_irqsave(&igb->tmreg_lock, flags);
+		if (igb->ptp_blocked) {
+			spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+			return -EBUSY;
+		}
 		tsim = rd32(E1000_TSIM);
 		if (on)
 			tsim |= TSINTR_SYS_WRAP;
@@ -1533,6 +1589,7 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 				 ktime_get_real_ns());
 	}
 out:
+	adapter->ptp_blocked = false;
 	spin_unlock_irqrestore(&adapter->tmreg_lock, flags);
 
 	wrfl();

base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
-- 
2.98.0

