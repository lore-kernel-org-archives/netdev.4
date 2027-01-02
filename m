Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882843;
	b=poTtEry0RtgK1DNASCYLQVNuZP2lhQIZkDVXTgQd34cHO0TC/OE0rxjGVZbFPmxS6aYH
	 Biq13ywZ3jbtmouYbOi7FusdayzXRBazFVChXgaiWOKcFTuTwoiMMUkUQYaQn9RnG6qjf
	 eRdpCcbq3HcXeAzSl4VLtluzxErkFTq7ykHqI9AkZmBkJnUNA9fgSr+1hZG/qLwT9vCOA
	 LOB9bgHhRaBwTqJmHqzUG14erOnMNM1WVzInJnpiRc9U8+7MjdEhpYc30Ey5rEN9kD09E
	 BLBXfEoWfiRBdKb3VJMdNy26vqnfciBWfCg3rt9xmHPOrbWiIWNXQlhHQr4rcEXurNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	b=pv6aJEAq18ADUQiAHJlrLY7gSjWPKk0Ap43JaR/YffMEbvZG6J1F147NI1Ml7kqnWU0K
	 l5UGwiMMSpBazENSovtwUfAn0Fy5MQJUYrskWMIzHlg+7idw0D0+/r+yCUky5DH8qPuDK
	 abJe8bHB26N+D8hE75D/0L8a7A2KxAOHAkaLctAlUoSxIoZqGDS1q8jhrZQ9i1yKFstUp
	 aX8j3CZ5iOsRQLWdwtgdo28p6hSljTe5MzI+HviPz2g5H8PCFkqImzyQawgcNbBQOXAB/
	 SrX9Sg6wNy6g3aPYauhAvZ7tjXJPHHDDYoL6JU3m/iwfrkPo3MIySyDfP1Xy6N3uawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=VnbzdBjE;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3A4606A689
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 09:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3A4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=VnbzdBjE
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 47B22240101
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 10:40:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798882841;
	bh=0b2DXnY6qpYZzUPfoQ9gtY7XU2OOR3aWeeSYizeDiak=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=VnbzdBjEurIKmmhXr8dczUTNnIjEa6EN34xmCVUdJSmiosdVtEfEF2gUfEqp3WOg3
	 e+u3kMrPI+x4N9/ZbWjHeq8WBnb5UGK5FtCdzWHXCnaXEXlCoiEKQWdi6tukRvopEI
	 Pry/Yt5FLKTC+5BUrSGxU9HL6bmcyjuAeTikuWRNW1Id6ur0kWxZEAikA2s868dg8B
	 Zn0d08+xBhyV3YdxSpSUaCniTh/C4eue8YBvI0B1k5aG1qX8NeB8gUrYiaE+UaryNB
	 STCGIUK0iaKTm3z3A6FbdoVuQN/Fw4dA8EDIB/4O8ZypsSneGpg8RGI5CfWKoIIkTM
	 8k8k3G3jWiUYw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k1bJk3r9mz9rxG;
	Sat,  2 Jan 2027 10:40:38 +0100 (CET)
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
Subject: [PATCH iwl-net RESEND 2/2] igb: set the clock frequency again after a reset
Date: Sat, 02 Jan 2027 09:40:38 +0000
Message-ID: <20270102094021.2674884-3-nick.hainke@posteo.de>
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

A reset of the adapter clears the frequency adjustment of the clock,
and igb_ptp_reset() does not write it again. The clock then runs at its
nominal rate, while the PTP core still reports the adjustment it was
given last.

Remember the value of the last adjfine call and write it again in
igb_ptp_reset(). The adjfine callbacks now store and write the value
under tmreg_lock, which igb_ptp_reset() holds, so that a new value from
user space is not lost to a reset that runs at the same time.

On an i210 with an adjustment of 100000 ppb the clock ran 99605 ppb
fast against CLOCK_MONOTONIC_RAW before an MTU change and 352 ppb slow
after it, and phc_ctl still showed 100000 ppb. With both patches, on a
kernel without debug options, the rate after a reset was within 200 ppb
of the rate before it, over 30 MTU changes, three down/up cycles and
three runtime resumes.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: e57b8bdb4833 ("igb: Add 1588 support to I210/I211.")
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
Tested on an i210 only. The 82576 has its own adjfine callback and
register layout, the 82580, i350, i354, i210 and i211 share the other
one. On the older chips the frequency is probably lost for longer than
the Fixes tag says, but I cannot show it.

Without the patch the rate was also back to nominal after a runtime
resume (3 of 3), with it the adjustment was kept (3 of 3). On a kernel
with KASAN and lockdep the largest difference was 651 ppb.

Test of the locking: a new frequency written from user space 0 to
150 ms after the start of an MTU change. Whether the call and the
reset overlapped in a given round was not recorded. With an
earlier form of the patch, in which the adjfine callbacks did not take
the lock, and that place widened by 100 ms for the test, the new value
was lost in 10 of 16 rounds: the PTP core reported it, the clock ran
at the old one, also after the next reset. With this patch and the
same delay it was kept in 16 of 16, and without the delay in 31 of 31,
also on a kernel with lockdep.

 drivers/net/ethernet/intel/igb/igb.h     |  1 +
 drivers/net/ethernet/intel/igb/igb_ptp.c | 48 +++++++++++++++++++-----
 2 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index ae852164fcbc..a4ad33788a13 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -656,6 +656,7 @@ struct igb_adapter {
 	ktime_t ptp_reset_start;
 	bool ptp_time_saved;
 	bool ptp_time_lost;
+	long ptp_delta;
 
 	struct ptp_pin_desc sdp_config[IGB_N_SDP];
 	struct {
diff --git a/drivers/net/ethernet/intel/igb/igb_ptp.c b/drivers/net/ethernet/intel/igb/igb_ptp.c
index 5d30267ff33e..41468794d9cf 100644
--- a/drivers/net/ethernet/intel/igb/igb_ptp.c
+++ b/drivers/net/ethernet/intel/igb/igb_ptp.c
@@ -191,29 +191,29 @@ static void igb_ptp_systim_to_hwtstamp(struct igb_adapter *adapter,
 }
 
 /* PTP clock operations */
-static int igb_ptp_adjfine_82576(struct ptp_clock_info *ptp, long scaled_ppm)
+static void igb_ptp_set_incvalue_82576(struct igb_adapter *igb,
+				       long scaled_ppm)
 {
-	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
-					       ptp_caps);
 	struct e1000_hw *hw = &igb->hw;
 	u64 incvalue;
 
+	lockdep_assert_held(&igb->tmreg_lock);
+
 	incvalue = adjust_by_scaled_ppm(INCVALUE_82576, scaled_ppm);
 
 	wr32(E1000_TIMINCA, INCPERIOD_82576 | (incvalue & INCVALUE_82576_MASK));
-
-	return 0;
 }
 
-static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
+static void igb_ptp_set_incvalue_82580(struct igb_adapter *igb,
+				       long scaled_ppm)
 {
-	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
-					       ptp_caps);
 	struct e1000_hw *hw = &igb->hw;
 	bool neg_adj;
 	u64 rate;
 	u32 inca;
 
+	lockdep_assert_held(&igb->tmreg_lock);
+
 	neg_adj = diff_by_scaled_ppm(IGB_82580_BASE_PERIOD, scaled_ppm, &rate);
 
 	inca = rate & INCVALUE_MASK;
@@ -221,6 +221,32 @@ static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
 		inca |= ISGN;
 
 	wr32(E1000_TIMINCA, inca);
+}
+
+static int igb_ptp_adjfine_82576(struct ptp_clock_info *ptp, long scaled_ppm)
+{
+	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
+					       ptp_caps);
+	unsigned long flags;
+
+	spin_lock_irqsave(&igb->tmreg_lock, flags);
+	igb->ptp_delta = scaled_ppm;
+	igb_ptp_set_incvalue_82576(igb, scaled_ppm);
+	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
+
+	return 0;
+}
+
+static int igb_ptp_adjfine_82580(struct ptp_clock_info *ptp, long scaled_ppm)
+{
+	struct igb_adapter *igb = container_of(ptp, struct igb_adapter,
+					       ptp_caps);
+	unsigned long flags;
+
+	spin_lock_irqsave(&igb->tmreg_lock, flags);
+	igb->ptp_delta = scaled_ppm;
+	igb_ptp_set_incvalue_82580(igb, scaled_ppm);
+	spin_unlock_irqrestore(&igb->tmreg_lock, flags);
 
 	return 0;
 }
@@ -1530,8 +1556,8 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 
 	switch (adapter->hw.mac.type) {
 	case e1000_82576:
-		/* Dial the nominal frequency. */
-		wr32(E1000_TIMINCA, INCPERIOD_82576 | INCVALUE_82576);
+		/* The reset has cleared the frequency adjustment. */
+		igb_ptp_set_incvalue_82576(adapter, adapter->ptp_delta);
 		break;
 	case e1000_82580:
 	case e1000_i354:
@@ -1544,6 +1570,8 @@ void igb_ptp_reset(struct igb_adapter *adapter)
 		     TSYNC_INTERRUPTS |
 		     (adapter->pps_sys_wrap_on ? TSINTR_SYS_WRAP : 0));
 		wr32(E1000_IMS, E1000_IMS_TS);
+		/* The reset has cleared the frequency adjustment. */
+		igb_ptp_set_incvalue_82580(adapter, adapter->ptp_delta);
 		break;
 	default:
 		/* No work to do. */
-- 
2.98.0

