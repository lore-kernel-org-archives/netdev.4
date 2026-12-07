Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674023;
	b=uaFsLdHrwtHc56vlWxpnSlXzUOM3gRsWe9/S0ESLAnrMgQ7wTNxCFJfVX8NReDQW+GHL
	 0mwgPlwzjhAQTB1FKzJRMbaVteqUHZ+kU/ls1lq+HjJkGeYwJ/RoSV9Zr6M5jypRrzIod
	 X24zTav9LtoEacXRGkFUAleI+VA88kiSLId4OF4H/njv3whfCpJbs+jS/dV3Y6B5fUZYe
	 UaX59La5tCc77bM8kt4He29qYpJ01bXzY5jP5Ts+hEiwJ2Xsn9bvBhVeWA7cM4Iq6eWQe
	 pRIfMVge6teYW3cOawbgFqjHPJDNIGNDIor6jdqniM3ub3BPi9ICkCXuxKqZqJg8JUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674023;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ODcTm+UdmZanHIGlFG5BFxA757E2r4eD59u1UEc9QUk=;
	b=TCNUkDBuF4IDwYQWCUd3GYKq0z/9Giu3Q3koocZLium7IK2BgEZrHfglQUj5jd/FeCVd
	 4bwESskrhvvFMz91nZVNFpbUFvJmyRaE04UcZmIrrT6kdgaAF8c0sYSD456+B0Y+orua7
	 gyWjVcBKQC/B8G4YMxs1zYQ3aTBmvvd2UT0cJYBVzzvOcofq06bto59cpq8L8wO/jsFgA
	 IW/sB4DyjaXVNoxcUKdnWki8y/e+J3vdV+7NREjVtjKCyb1BqhaUH7cm+kmUFRclfih3E
	 miah2OHcAygvIWLwo+a6LnFVfakpH844TxD8Bxp/RpeIF3MjLeT+5Nn5FKa1PjFEytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSBryUVa;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1529606A31C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1529606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSBryUVa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796674021; x=1828210021;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ODcTm+UdmZanHIGlFG5BFxA757E2r4eD59u1UEc9QUk=;
  b=ZSBryUVaXHo47hRQHo2CeSxXkDPwDIlZaX2SdgbfW1arX0PWwrCTIb8w
   9YadQpEqRA6vqRN75mtNeOCQ39QhBo3iQh3jt/pTWq9404RGoeR5FngQ8
   1NLXGNGFlLevYB4G5oQGnYAKxX+iSkdP84+h8m5H3O4OBM385P9szAlq1
   I6vQchpss1fd2l/vYA3r1fAX2WIdt7NRl+OoZU3OU97rEwKyKz4Sz+WK2
   jrLFS3QylfUttgKi4CDXd7Z53/QIo3gijbmeGTRE7vNRUnZ9FPi1Jj/iD
   WVVSCWeWF5DLX4QhZ2lZ3Yyp7HrHN+FFxq3N55Pz2yi851RHtXv17wob+
   g==;
X-CSE-ConnectionGUID: OSmYzip/TUmW8hDJcXnw2g==
X-CSE-MsgGUID: XGdEnaAzREmoVREYt8JUpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516839"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5516839"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:07:01 -0800
X-CSE-ConnectionGUID: 6sRJfIYFTWSt0GO+sbulSQ==
X-CSE-MsgGUID: Kgo8/TkOTC2fZNM1QVZYmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15256534"
Received: from unknown (HELO localhost.igk.intel.com) ([172.28.191.211])
  by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 12:07:00 -0800
From: Maciek Machnikowski <maciej.machnikowski@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: maciek@machnikowski.net,
	netdev@vger.kernel.org,
	vadim.fedorenko@linux.dev,
	Maciek Machnikowski <maciej.machnikowski@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH iwl-net v2] ice: fix slow signal rise on SDPs
Date: Mon,  7 Dec 2026 15:06:37 -0500
Message-ID: <20261207200637.151741-1-maciej.machnikowski@intel.com>
X-Mailer: git-send-email 2.56.1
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
---
v2:
- always set TRI_CTL, also when disabling the output (Vadim)
- add tested hardware to the commit message
v1: https://lore.kernel.org/intel-wired-lan/20261201080620.149128-1-maciej.machnikowski@intel.com/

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
index 30bc2d8aed9e..10ff28e0bf5a 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -1761,7 +1761,8 @@ static int ice_ptp_write_perout(struct ice_hw *hw, unsigned int chan,
 	wr32(hw, GLTSYN_AUX_OUT(chan, tmr_idx), val);
 
 	/* 4. write GPIO CTL reg */
-	val = GLGEN_GPIO_CTL_PIN_DIR_M;
+	/* TRI_CTL=1 drives SDPs high instead of tristating them */
+	val = GLGEN_GPIO_CTL_PIN_DIR_M | GLGEN_GPIO_CTL_TRI_CTL_M;
 	if (!!period)
 		val |= FIELD_PREP(GLGEN_GPIO_CTL_PIN_FUNC_M,
 				  8 + chan + (tmr_idx * 4));
-- 
2.56.0

