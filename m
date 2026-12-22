Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967210;
	b=tL7kIymsWoUdFY4l/zI9IEG+T0dY5WBnqroVnbP8TJDjP3X8pXzO7p9P4qsXSdf9ZxsZ
	 U4c0JMW0axFrAiEA8/RZixsq7SiKQOBGX6fUoYdmO1FIqIKKnzyaS6PAGvVcolD/+lDiB
	 oLcPPXfgu8X2XgrpzmUKls5eBjIT0qgpR+oaqBQ4hom+sQMsc0jOt6POMFo5rqadba5r4
	 ro2ckcagXKg1cBcWmeTsX3vI9mErmTxDneQ+zR0bn7czrsQ5DL7UtJ+jHzioBm2FtXjQ1
	 GNHe0LFpWGApzykW5vaWHJWdBpFsom/9RFHVTHm5zmEYI4pZIkkIgZUeW4M5hJQZzaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HLXOSHzLCFSk/1JopcZ57PqpoibhoZS53rzO5jDIR4o=;
	b=zZ1zgooGjLVyxcx5Z61skShOkybNJfFCQuaCo6VcSDfaTJWz8+qqSEf7BlFLsmLQ/Oc0
	 L6rPZQGMH2P9/9+36sT8a0iR2pVh2MoG6jATK326wjzl4h7LPQek/kKII0tk4lQ/O+QSs
	 zsCPyOTzWktfE1mWmnD1mQtM5kB87RFpHv9eF7+27xHvtLE78JAar+bU+FfjHawRarsKY
	 NcOiQjkCVGb7nEVegyZl0YNcdenXpBN+1H825SE86L5UXnf9lFW1SZgrdgZ4q6LdmKuXk
	 310Nb/ozR7LOMqGwkutv1iQTXjp23aP4PyavhumoZRHYGxMepxhdcDNjTnLfVpoZS4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu+iZi7P;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB63606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 19:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zu+iZi7P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797967210; x=1829503210;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=HLXOSHzLCFSk/1JopcZ57PqpoibhoZS53rzO5jDIR4o=;
  b=Zu+iZi7Pm+jcfb0oLaUpi/sMDsi34PnROaeMbWhkYvluK2/QrzM8nMDC
   vaWFAE2GtvyF59cFjcJFaiIXqqwu3fLiIqSFVpsTkP3oifd5+rc8RuH8E
   q2kcHupM5woWYhTmF/Lj27RV/eiPcBv5fhJvKz1vliPo7anPImq5/Ca8K
   BnG1CoVOr4CqDFJOr537qliWDcjJAaY7AonjMj1aHKBSYSkY7O2jX965b
   ToSJSH5mc7AP+N0B0oPgkosB7n40hKxEU7l5jQRhdAfXFlr13E+T98P2N
   338AjRdrfQ17j/EhVZYHcM+3Y5u+wdJ6Ov3rm5LIch0oUdDcB2KDPyEot
   g==;
X-CSE-ConnectionGUID: Ofl2ExubQmCT6edPiXBSuA==
X-CSE-MsgGUID: WTGZkwdUSxOk1bVGMEjAig==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6973791"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6973791"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:20:09 -0800
X-CSE-ConnectionGUID: zmhEnrUFTfSC9bhgma2GEA==
X-CSE-MsgGUID: UzYO/VEgRuqXdjjym+YBGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19209105"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by orviesa002.jf.intel.com with ESMTP; 22 Dec 2026 11:20:09 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Maciek Machnikowski <maciej.machnikowski@intel.com>,
	anthony.l.nguyen@intel.com,
	jacob.e.keller@intel.com,
	przemyslaw.kitszel@intel.com,
	vadim.fedorenko@linux.dev,
	richardcochran@gmail.com
Subject: [PATCH net] ice: fix slow signal rise on SDPs
Date: Tue, 22 Dec 2026 11:19:55 -0800
Message-ID: <20261222192000.3463938-1-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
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

From: Maciek Machnikowski <maciej.machnikowski@intel.com>

When an SDP (Software Definable Pin) is configured as a periodic output,
the driver already sets PIN_DIR (output) and PIN_FUNC (routing the pin
to the timer's AUX output) in GPIO_CTL, but leaves TRI_CTL cleared. Per
the hardware definition, TRI_CTL (bit 5) is meaningful only for single
ended GPIOs configured as output and driven high: 0b tristates the pin,
1b drives it high.

With TRI_CTL cleared, the pin is driven low but tristated instead of
driven high, so the high level comes only from the pull-up and the
rising edge is slow. A device that timestamps this signal sees the
rising edge late. The measured delay was ~6 us, and it depends on the
board and the load on the line. This adds an offset and jitter between
the PHC and the device that consumes the signal. Examples are a second
NIC using EXTTS, a DPLL input or a measurement instrument.

The problem was found during development, while validating periodic
output signal quality with an oscilloscope. It was not found by static
analysis.

To reproduce, enable a 1 PPS periodic output on one of the SDPs, e.g.:

  testptp -d /dev/ptpX -L <pin>,2
  testptp -d /dev/ptpX -p 1000000000

and probe the pin with an oscilloscope. The rising edge is delayed by
~6 us.

Set TRI_CTL, the only missing bit, whenever the pin is configured as an
output, so it is actively driven high. TRI_CTL has no effect while the
pin is driven low, so it is safe to set it also when the periodic output
is disabled. With this change the rising edge delay drops from ~6 us to
~50 ns. This has no effect on pins that are not single ended SDPs, such
as the differential 1PPS output.

This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware
agnostic.

Fixes: 172db5f91d5f ("ice: add support for auxiliary input/output pins")
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Maciek Machnikowski <maciej.machnikowski@intel.com>
Tested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
IWL: https://lore.kernel.org/intel-wired-lan/20261207200637.151741-1-maciej.machnikowski@intel.com/

 drivers/net/ethernet/intel/ice/ice_hw_autogen.h | 1 +
 drivers/net/ethernet/intel/ice/ice_ptp.c        | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
index 082ad33c53dc..1d538a04196c 100644
--- a/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
+++ b/drivers/net/ethernet/intel/ice/ice_hw_autogen.h
@@ -154,6 +154,7 @@
 #define GLGEN_CLKSTAT_SRC			0x000B826C
 #define GLGEN_GPIO_CTL(_i)			(0x000880C8 + ((_i) * 4))
 #define GLGEN_GPIO_CTL_PIN_DIR_M		BIT(4)
+#define GLGEN_GPIO_CTL_TRI_CTL_M		BIT(5)
 #define GLGEN_GPIO_CTL_PIN_FUNC_S		8
 #define GLGEN_GPIO_CTL_PIN_FUNC_M		ICE_M(0xF, 8)
 #define GLGEN_RSTAT				0x000B8188
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index db1d0e42ae52..3cffae1e5605 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1734,7 +1734,8 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
 	wr32(hw, GLTSYN_AUX_OUT(chan, tmr_idx), val);
 
 	/* 4. write GPIO CTL reg */
-	val = GLGEN_GPIO_CTL_PIN_DIR_M;
+	/* TRI_CTL=1 drives SDPs high instead of tristating them */
+	val = GLGEN_GPIO_CTL_PIN_DIR_M | GLGEN_GPIO_CTL_TRI_CTL_M;
 	if (!!period)
 		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
 				  8 + chan + (tmr_idx * 4));
-- 
2.47.1

