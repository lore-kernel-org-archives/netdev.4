Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257380;
	b=2QisOS8cXQUjqmJA6M1Y/hpz3N2uBzg1drbdZQNKyexuN9dLEvKcw99NcWKavoEqPpkp
	 JqFC0eSbfll8fSKlqoxlDbY5g4PbkuVhmnl1QnFDZzay1SwbMaPjidgJx7f50zc2TRb64
	 QYAtBWY5J0qtYUwRbhZ3g7BSVnkK6z7r9E8lTzz3hWlosEvHudT6sykOiLbVpRWbUmT1B
	 BtnyAMdtipubMXoWSI5dcM/7oJDA++HDBlEljg9yV5vrypCZ5MRh0rX+12FkRy0WJPmSf
	 dp+sr8ptegM3BQr7wQxPxu7t8QMPcM3mO6/f38Ihh37lObqUhyA4mJJtOrnnF7XBskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I13I2tzamrnCU97pdrnmNxLZhTjiOON2S3J3HdVVL6A=;
	b=mJAVtHq5ySA4Kbs8RNI5nZuZLACal+PWm4LOGAWtPm+nvdJ1qD1wbF2+AeZPXxfe3hZo
	 10s8ecs40LHTNzfLiueH7a4SQnjiB6OxIqcEZr1qp+HVzAJDY2c20Fk6AvfQJ8nFA0LgZ
	 VgxADVM4websCh9TD/MXKGI80HqrX9x+Y+iksKEazJPI7Rvr0xtyIMaKqn36EJao3pX6a
	 xUpMMEy0UppTLofTLbPqOJUW7VVnqBmtjkFn/GW3DfVOSQYp+nvFhH4cALIrtFsr7NxhF
	 /7xo/b3yOt2sOyH0EnHKFo6WeJArptSiV5jAnmHUUBkL3Qx0pQY5zSYOQbUP/VD+bcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWoTRifX;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6B2606A32F
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 00:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWoTRifX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796257380; x=1827793380;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=I13I2tzamrnCU97pdrnmNxLZhTjiOON2S3J3HdVVL6A=;
  b=cWoTRifXnJ4Ih01fjNIbvEf3v/4FIoXMPFjrDKTqSWHhlASEqDfUJKuK
   ZFf8Y7IkhkcH06EIVn8v4r1+YIAPsUW9/TKTNV9tKe0lOsUCJn8+I/fAB
   AWbqv52w6PU4QJswY/MfcEZW/SmH5H2lpsr7KFFCOb+4KX0k3WZue0HGJ
   V98aUXycz1AtXL4Amifgt9b5WW6i7ZrUj/U89+WcKhul+iuwKJC75cCy6
   u4uPvzQGq2COK3l6gs9r58yM43ul4RCvj4xVYlCz5UZVfKhGqPktj6DSk
   GKv3+4xNtnqcVfZBaga3JaTqJrPpF3TrvmH1MfPgmFWIDoSyvOhIMHtMO
   w==;
X-CSE-ConnectionGUID: RQXkrDj0QhidXqwu6cFq4A==
X-CSE-MsgGUID: wfOeK3OLQxCZ0NxjnU165A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110474"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110474"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:22:58 -0800
X-CSE-ConnectionGUID: d9NHpXjpRmK9M68U4k94/g==
X-CSE-MsgGUID: tMklqUbzQ369nhlzLGsRZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13481384"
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
Cc: Petr Oros <poros@redhat.com>,
	anthony.l.nguyen@intel.com,
	arkadiusz.kubalewski@intel.com,
	david.m.ertman@intel.com,
	marcin.szycik@intel.com,
	przemyslaw.kitszel@intel.com,
	richardcochran@gmail.com,
	Alexander Nowlin <alexander.nowlin@intel.com>
Subject: [PATCH net-next 2/4] ice: describe generic DPLL pins from firmware pin classification
Date: Wed,  2 Dec 2026 16:22:44 -0800
Message-ID: <20261203002248.348492-3-anthony.l.nguyen@intel.com>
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

From: Petr Oros <poros@redhat.com>

When the number of CGU pins reported by firmware does not match the
static pin table for the device, the driver falls back to the generic
pins added by commit 6e58c33106220c ("ice: fix crash on probe for DPLL
enabled E810 LOM"), named "0" to "15". The same labels are used for
inputs and outputs, so a PIN_ID_GET lookup by board label fails with
"multiple matches" for any index present on both sides and userspace
such as synce4l cannot address the pin at all. The pin type is guessed
from the current frequency and no supported frequency list is exposed.

Firmware already classifies every input pin. Get CGU Input Config
(0x0C63) returns a type field marking GPS, PHY recovered clock and
external inputs, and a capability field with the supported 1PPS and
10 MHz frequencies. The driver discards both, ice_dpll_pin_state_update()
passes NULL for them.

Use them in the generic path. Inputs become GNSS-<n>, RCLK-<n>, EXT-<n>,
or IN-<n> when firmware reports no kind, with the matching dpll pin type
and frequency list. An external input flagged as accepting any frequency
advertises the standard 1PPS and 10 MHz pair. Outputs become OUT-<n>.
Labels are unique across both directions and the 16 pin limit, which
existed only because of the static label table, is gone. Labels that
happened to be unique before, indexes above the smaller of the two pin
counts, change as well.

On an E810-C timing board firmware reports the C827 recovered clock
inputs as PHY, the SMA inputs as external with 1PPS and 10 MHz, and the
GNSS input as GPS with 1PPS, matching the static table for that board.
A vendor board with 8 inputs and 15 outputs, which takes the generic
path today, gets addressable and correctly typed pins instead of
ambiguous numbers. The DPLL registration on such boards is fixed by
"ice: DPLL init fixes for E810 timing boards" on iwl-net, this patch
is independent of it.

Signed-off-by: Petr Oros <poros@redhat.com>
Reviewed-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_dpll.c   | 72 +++++++++++++++++----
 drivers/net/ethernet/intel/ice/ice_dpll.h   |  2 +
 drivers/net/ethernet/intel/ice/ice_ptp_hw.c | 31 +++++++++
 drivers/net/ethernet/intel/ice/ice_ptp_hw.h |  2 +
 4 files changed, 95 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 1c853fd4a6bd..889d0e40b8bf 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4721,10 +4721,60 @@ static void ice_dpll_phase_range_set(struct dpll_pin_phase_adjust_range *range,
 	range->max = phase_adj;
 }
 
+/**
+ * ice_dpll_init_info_pin_generic_input - describe a generic input pin
+ * @pf: board private structure
+ * @pin: pin to describe
+ *
+ * Derive the pin type, board label and supported frequencies from the pin
+ * classification reported by firmware.
+ *
+ * Return:
+ * * 0 - success
+ * * negative - AQ failure
+ */
+static int
+ice_dpll_init_info_pin_generic_input(struct ice_pf *pf, struct ice_dpll_pin *pin)
+{
+	u8 type, caps, num;
+	const char *kind;
+	int ret;
+
+	ret = ice_aq_get_input_pin_cfg(&pf->hw, pin->idx, NULL, &type, &caps,
+				       NULL, NULL, NULL);
+	if (ret)
+		return ret;
+
+	if (type & ICE_AQC_GET_CGU_IN_CFG_TYPE_GPS) {
+		pin->prop.type = DPLL_PIN_TYPE_GNSS;
+		kind = "GNSS";
+	} else if (type & ICE_AQC_GET_CGU_IN_CFG_TYPE_PHY) {
+		pin->prop.type = DPLL_PIN_TYPE_MUX;
+		kind = "RCLK";
+	} else if (type & ICE_AQC_GET_CGU_IN_CFG_TYPE_EXTERNAL) {
+		pin->prop.type = DPLL_PIN_TYPE_EXT;
+		kind = "EXT";
+		if (caps & ICE_AQC_GET_CGU_IN_CFG_FLG1_ANYFREQ)
+			caps |= ICE_AQC_GET_CGU_IN_CFG_FLG1_1PPS_SUPP |
+				ICE_AQC_GET_CGU_IN_CFG_FLG1_10MHZ_SUPP;
+	} else {
+		pin->prop.type = pin->freq == ICE_DPLL_PIN_GEN_RCLK_FREQ ?
+				 DPLL_PIN_TYPE_MUX : DPLL_PIN_TYPE_EXT;
+		kind = "IN";
+	}
+	snprintf(pin->label, sizeof(pin->label), "%s-%u", kind, pin->idx);
+	pin->prop.board_label = pin->label;
+	pin->prop.freq_supported =
+		ice_cgu_get_pin_freq_supp_by_caps(caps, &num);
+	pin->prop.freq_supported_num = num;
+
+	return 0;
+}
+
 /**
  * ice_dpll_init_info_pins_generic - initializes generic pins info
  * @pf: board private structure
- * @input: if input pins initialized
+ * @input: if we are initializing input pins
  *
  * Init information for generic pins, cache them in PF's pins structures.
  *
@@ -4735,13 +4785,10 @@ static void ice_dpll_phase_range_set(struct dpll_pin_phase_adjust_range *range,
 static int ice_dpll_init_info_pins_generic(struct ice_pf *pf, bool input)
 {
 	struct ice_dpll *de = &pf->dplls.eec, *dp = &pf->dplls.pps;
-	static const char labels[][sizeof("99")] = {
-		"0", "1", "2", "3", "4", "5", "6", "7", "8",
-		"9", "10", "11", "12", "13", "14", "15" };
 	u32 cap = DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;
 	enum ice_dpll_pin_type pin_type;
-	int i, pin_num, ret = -EINVAL;
 	struct ice_dpll_pin *pins;
+	int i, pin_num, ret = 0;
 	u32 phase_adj_max;
 
 	if (input) {
@@ -4756,12 +4803,9 @@ static int ice_dpll_init_info_pins_generic(struct ice_pf *pf, bool input)
 		phase_adj_max = pf->dplls.output_phase_adj_max;
 		pin_type = ICE_DPLL_PIN_TYPE_OUTPUT;
 	}
-	if (pin_num > ARRAY_SIZE(labels))
-		return ret;
 
 	for (i = 0; i < pin_num; i++) {
 		pins[i].idx = i;
-		pins[i].prop.board_label = labels[i];
 		ice_dpll_phase_range_set(&pins[i].prop.phase_range,
 					 phase_adj_max);
 		pins[i].prop.capabilities = cap;
@@ -4769,12 +4813,16 @@ static int ice_dpll_init_info_pins_generic(struct ice_pf *pf, bool input)
 		ret = ice_dpll_pin_state_update(pf, &pins[i], pin_type, NULL);
 		if (ret)
 			break;
-		if (input && pins[i].freq == ICE_DPLL_PIN_GEN_RCLK_FREQ)
-			pins[i].prop.type = DPLL_PIN_TYPE_MUX;
-		else
+		if (!input) {
+			snprintf(pins[i].label, sizeof(pins[i].label),
+				 "OUT-%u", pins[i].idx);
+			pins[i].prop.board_label = pins[i].label;
 			pins[i].prop.type = DPLL_PIN_TYPE_EXT;
-		if (!input)
 			continue;
+		}
+		ret = ice_dpll_init_info_pin_generic_input(pf, &pins[i]);
+		if (ret)
+			break;
 		ret = ice_aq_get_cgu_ref_prio(&pf->hw, de->dpll_idx, i,
 					      &de->input_prio[i]);
 		if (ret)
diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.h b/drivers/net/ethernet/intel/ice/ice_dpll.h
index 82d21cc131ef..9729b24a3907 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.h
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.h
@@ -6,6 +6,7 @@
 
 #include "ice.h"
 
+#define ICE_DPLL_PIN_LABEL_LEN		16
 #define ICE_DPLL_RCLK_NUM_MAX	4
 #define ICE_DPLL_TXCLK_NUM_MAX	2
 #define E825_EXT_EREF_PIN_IDX	0
@@ -84,6 +85,7 @@ struct ice_dpll_pin {
 	bool active;
 	bool hidden;
 	enum ice_e825c_ref_clk tx_ref_src;
+	char label[ICE_DPLL_PIN_LABEL_LEN];
 };
 
 /** ice_dpll - store info required for DPLL control
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
index 8cbf36528c43..f5860dd807ef 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.c
@@ -6112,6 +6112,37 @@ ice_cgu_get_pin_freq_supp(struct ice_hw *hw, u8 pin, bool input, u8 *num)
 	return t[pin].freq_supp;
 }
 
+/**
+ * ice_cgu_get_pin_freq_supp_by_caps - get supported frequencies from pin caps
+ * @caps: input pin capability flags from Get CGU Input Config
+ * @num: number of returned frequencies
+ *
+ * Return: array of supported frequencies, NULL if no fixed frequency is
+ * advertised.
+ */
+struct dpll_pin_frequency *
+ice_cgu_get_pin_freq_supp_by_caps(u8 caps, u8 *num)
+{
+	bool pps = caps & ICE_AQC_GET_CGU_IN_CFG_FLG1_1PPS_SUPP;
+	bool mhz = caps & ICE_AQC_GET_CGU_IN_CFG_FLG1_10MHZ_SUPP;
+
+	if (pps && mhz) {
+		*num = ARRAY_SIZE(ice_cgu_pin_freq_common);
+		return ice_cgu_pin_freq_common;
+	}
+	if (pps) {
+		*num = ARRAY_SIZE(ice_cgu_pin_freq_1_hz);
+		return ice_cgu_pin_freq_1_hz;
+	}
+	if (mhz) {
+		*num = ARRAY_SIZE(ice_cgu_pin_freq_10_mhz);
+		return ice_cgu_pin_freq_10_mhz;
+	}
+	*num = 0;
+
+	return NULL;
+}
+
 /**
  * ice_cgu_get_pin_name - get pin's name
  * @hw: pointer to the hw struct
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
index 17000df77ce9..c607627350df 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp_hw.h
@@ -367,6 +367,8 @@ int ice_cgu_get_num_pins(struct ice_hw *hw, bool input);
 enum dpll_pin_type ice_cgu_get_pin_type(struct ice_hw *hw, u8 pin, bool input);
 struct dpll_pin_frequency *
 ice_cgu_get_pin_freq_supp(struct ice_hw *hw, u8 pin, bool input, u8 *num);
+struct dpll_pin_frequency *
+ice_cgu_get_pin_freq_supp_by_caps(u8 caps, u8 *num);
 const char *ice_cgu_get_pin_name(struct ice_hw *hw, u8 pin, bool input);
 int ice_get_cgu_state(struct ice_hw *hw, u8 dpll_idx,
 		      enum dpll_lock_status last_dpll_state, u8 *pin,
-- 
2.47.1

