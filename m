Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605339;
	b=l62nkpZwqPi6JzhpSs6UOT41uCzlyBTkUyNBHr2aAZbx2dVDdZQCcOn9/5jzirSs7ZbX
	 LdQa2bgDzesn3XSD9Sqw3pr6jP43mKqWQxLWwkfcnkz0VUr8MR9MsK0307mamaJ6GRjPd
	 6b7DksA4dNDc6dv2XsfxK8VyrZt0xkWi+/e+wnld9gRKHCGkuFYQNhECOElVSPJ3at5r1
	 SJViJj34VCfYIL6FllAvQp+l52PntA1fj3il9T1R+8dNNMAdlZcTzdaP61Tc37UV3p+pO
	 gPGW0Zf1nFWNsFzffDWrGndZ/RBsLOnULxV+290K8lJy5moDptLZvGWGXAtnQ1iY2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605339;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9C5g1/heO1u68RLqTok/d2zEQQfgknuDA+bTl4UFAyM=;
	b=HJS4PWQKwCLyzBPm6c1M3SDUHd7GYkU3/cWtGfaEsvinFNgspJ9qHVZJQ/hPqdmZlgqx
	 3t7oFTGDolLcHRCgwJmP6fv0q/Hsg5OlMVQJ6tP2teF+czDgRhssIeuwQQCIsxomIXvni
	 QS8KSuw67RIpuzDIoDDIdOZrr7zprdiJZ5+M/GJ84a/zc7DY1YBx8noGvTB1OsqtlZ0Z+
	 SqJu7UT8A/uoxZPCW+40MWsP4NSUN6yXjd11LATXZ/XvaXxD4AWYfTNK+nkrhwPSXZgo2
	 muG1uuvMDTJMRA4DuXqernRv6Wz9x59W+zq01a0QLd7kMsZ249SgT2U74iEtJc/UeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZaqtOAL6;
	arc=none smtp.remote-ip=91.218.175.145
Received: from mta0.migadu.com (out-145.mta0.migadu.com [91.218.175.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA81606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA81606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZaqtOAL6
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aFD9FFTAaUVX94SHQe8Kjxx9PIeaihyg7UeC6I2N7D8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797605336; v=1; x=1798210136;
 b=ZaqtOAL6fT27+DkRn00KijrOM/u12IM+D3S/Wg/6yvNFLIYkA3Gl34xGthNctpeX8r8O3PHu
 RjlwYoioZd9mt7oqJ0P0CN4Iwf4QgAKseLHZoLHG8bdndwma0kyBnsde6oFNVj3yYXE3WaVB1VN
 lpX1NP2c4xw2d7THIunRJx4E=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 752be919877b1e14;
	Fri, 18 Dec 2026 14:48:56 +0000
X-Mizu-Trace-ID: 752be919877b1e14
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH net-next v2] ice: make devlink param to configure misc ITR
Date: Fri, 18 Dec 2026 14:48:46 +0000
Message-ID: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
X-Mailer: git-send-email 2.52.0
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

ICE driver processes Tx hardware timestamps in the misc hardirq.
Even at 50us the hardware holds ready timestamps long enough to cap
the Tx timestamp rate on high pps rates. Make the rate configurable
through devlink param with the range of 24 to 124 us keeping 50 us
as default. The low limit of 24 us was figured during extensive tests
and lower values showed no improvements.

Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 Documentation/networking/devlink/ice.rst      |  3 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 96 ++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_txrx.h     |  1 +
 3 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..e2294a6740fe 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -104,6 +104,9 @@ Parameters
         one port capacity at cost of the another. User needs to disable
         local forwarding on one of the ports in order have increased capacity
         on the ``prioritized`` port.
+   * - ``misc_interrupt_rate``
+     - runtime
+     - Set the misc interrupt rate.  The range is from 24 to 124 us
 
 Info versions
 =============
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..c556c474fbb1 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1639,10 +1639,84 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+	u32 val;
+
+	if (!ice_pf_state_is_nominal(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
+		return -EPERM;
+	}
+	
+	val = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
+	if (val == U32_MAX) {
+		NL_SET_ERR_MSG_MOD(extack, "The bus is not ready");
+		return -ENXIO;
+	}
+	val <<= ICE_ITR_GRAN_S;
+	if (val > U8_MAX) {
+		NL_SET_ERR_MSG_MOD(extack, "Wrong value read");
+		return -E2BIG;
+	}
+	ctx->val.vu8 = val;
+
+	return 0;
+}
+
+static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+
+	if (!ice_pf_state_is_nominal(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
+		return -EPERM;
+	}
+
+	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
+	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
+	ice_flush(hw);
+
+	return 0;
+}
+
+static int
+ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
+				   union devlink_param_value *val,
+				   struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+
+	if (ice_is_safe_mode(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is in safe mode");
+		return -EPERM;
+	}
+	if (!IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US)) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "ITR granularity is always %ld us",
+				       ICE_ITR_GRAN_US);
+		return -EINVAL;
+	}
+	if (val->vu8 < ICE_ITR_40K || val->vu8 > ICE_ITR_8K) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "ITR is between %d and %d us",
+				       ICE_ITR_40K, ICE_ITR_8K);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 enum ice_param_id {
 	ICE_DEVLINK_PARAM_ID_BASE = DEVLINK_PARAM_GENERIC_ID_MAX,
 	ICE_DEVLINK_PARAM_ID_TX_SCHED_LAYERS,
 	ICE_DEVLINK_PARAM_ID_LOCAL_FWD,
+	ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
 };
 
 static const struct devlink_param ice_dvl_rdma_params[] = {
@@ -1683,6 +1757,16 @@ static const struct devlink_param ice_dvl_sched_params[] = {
 			     ice_devlink_local_fwd_validate),
 };
 
+static const struct devlink_param ice_dvl_misc_irq_rate_params[] = {
+	DEVLINK_PARAM_DRIVER(ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
+			     "misc_interrupt_rate",
+			     DEVLINK_PARAM_TYPE_U8,
+			     BIT(DEVLINK_PARAM_CMODE_RUNTIME),
+			     ice_devlink_misc_irq_rate_get,
+			     ice_devlink_misc_irq_rate_set,
+			     ice_devlink_misc_irq_rate_validate),
+};
+
 static void ice_devlink_free(void *devlink_ptr)
 {
 	devlink_free((struct devlink *)devlink_ptr);
@@ -1791,11 +1875,16 @@ int ice_devlink_register_params(struct ice_pf *pf)
 	if (status)
 		goto unregister_rdma_params;
 
+	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
+				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
+	if (status)
+		goto unregister_msix_params;
+
 	if (hw->func_caps.common_cap.tx_sched_topo_comp_mode_en)
 		status = devl_params_register(devlink, ice_dvl_sched_params,
 					      ARRAY_SIZE(ice_dvl_sched_params));
 	if (status)
-		goto unregister_msix_params;
+		goto unregister_misc_irq_params;
 
 	value.vu32 = pf->msix.max;
 	devl_param_driverinit_value_set(devlink,
@@ -1813,6 +1902,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
 
 	return 0;
 
+unregister_misc_irq_params:
+	devl_params_unregister(devlink, ice_dvl_misc_irq_rate_params,
+			       ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
 unregister_msix_params:
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
@@ -1831,6 +1923,8 @@ void ice_devlink_unregister_params(struct ice_pf *pf)
 			       ARRAY_SIZE(ice_dvl_rdma_params));
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
+	devl_params_unregister(devlink, ice_dvl_misc_irq_rate_params,
+			       ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
 
 	if (hw->func_caps.common_cap.tx_sched_topo_comp_mode_en)
 		devl_params_unregister(devlink, ice_dvl_sched_params,
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
index 5e517f219379..9d54b69d76d7 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.h
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
@@ -230,6 +230,7 @@ struct ice_pkt_ctx {
 #define ICE_TX_ITR	ICE_IDX_ITR1
 #define ICE_ITR_8K	124
 #define ICE_ITR_20K	50
+#define ICE_ITR_40K	24
 #define ICE_ITR_MAX	8160 /* 0x1FE0 */
 #define ICE_DFLT_TX_ITR	ICE_ITR_20K
 #define ICE_DFLT_RX_ITR	ICE_ITR_20K
-- 
2.52.0

