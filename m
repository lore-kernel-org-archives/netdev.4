Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465133;
	b=mJzwVkUMLAIxc+ZqquGTa+iPbAo0UeJhKIDbkrtvkBrq/iJp+qJqFwho4imDApSVFbYd
	 UbUnv9w3zkp/VcowjQrUl4ZIw7LYgL3WylWrWaVdgiDwAMV/PCJgGqu39F3iZeQYlsmNn
	 846dy9a093ba72APjdAJ18fn91mgTP2A+VtKIB23sd7rVB9ieE3iUT7iSh+0xix9iMNIV
	 itfUvU6mQyR2MvGFAWdd9VcCzF9gi/JBuglTI7HTqpuOH0ITpNcjerId4HSZCt8UVwxEt
	 bEOw15ZGYMlFJD5Rd9UgDcvugHjeWTwveR76tSPKQpzafNYx1Vg7Ipbdb9m85IbVAJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465133;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rRjN4hd+TMpGV7umr1Vfxh6i8ZonuL21Zdgv5nCDh8A=;
	b=AwGD8ndSRzajuBANaoNR8APbDNLbVtYWBtOkuagGx7X83h0GZf4ReEejBOwl6HDAZKli
	 haD7+aj/1F91uHM4aTusCUvVC4aQz75Bh5npuassr85ekoyX4RYN8reQVT3OgFE0yTDnB
	 7GDGNYkzi8U2OytGHRXkGVUPwmi4E1mLbJ5y1MT5allvpMV7QQ7JZBbOa+yXiqUFbEwND
	 JfyiUnsCjguiFYxea2xCI7wCrf9ULYtBjn3Y5Z+r6Ny+Rg81jlhXlyMS9z6AYwau+ZUSu
	 QJq+HMHS8SrcVei+Qxvqur/Y1aBvwakaBhrSJvrkXmsU5MGuq8dvWICB80yGwe0EbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QZv8jbNU;
	arc=none smtp.remote-ip=91.218.175.218
Received: from mta0.migadu.com (out-218.mta0.migadu.com [91.218.175.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F817606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F817606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QZv8jbNU
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7QewK+w5t5q4XMtJ21Ajy8kCgY9h72mOmyg1tloCCvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797465128; v=1; x=1798069928;
 b=QZv8jbNUghnHMmr3d5xFGfrSzrgb54LF9agfG+JKuRVAQnL0GaJqQJ15qQU+g2Lf6seYZzEL
 PWcdMvxOTcvK+w/l/rWgtBUbXRfWcIbgD/DYrfckfd0xtH97Lpta8XQtA9E7tyeIbdR3gGqavxV
 r3HPrbceb6rzcfoCrziGDF1M=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6400c9a41770473;
	Wed, 16 Dec 2026 23:52:08 +0000
X-Mizu-Trace-ID: c6400c9a41770473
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
Subject: [PATCH net-next] ice: make devlink param to configure misc ITR
Date: Wed, 16 Dec 2026 23:52:04 +0000
Message-ID: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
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
At 124us the hardware holds ready timestamps long enough to cap
the Tx timestamp rate on high pps rates. Make the rate configurable
through devlink param with the range of 24 to 124 us keeping 124 us
as default. The low limit of 24 us was figured during extensive tests
and lower values showed no improvements.

Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 Documentation/networking/devlink/ice.rst      |  3 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 65 +++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_txrx.h     |  1 +
 3 files changed, 69 insertions(+)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..4b1af6647add 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -79,6 +79,9 @@ Parameters
      - Set the min MSI-X that will be used by the PF. This value inform how many
        MSI-X will be allocated statically. The range is from 2 to value set
        in msix_vec_per_pf_max.
+   * - ``misc_interrupt_rate``
+     - runtime
+     - Set the misc interrupt rate.  The range is from 24 to 124 us
 
 .. list-table:: Driver specific parameters implemented
     :widths: 5 5 90
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..141cb317c15e 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+
+	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
+	ctx->val.vu8 <<= ICE_ITR_GRAN_S;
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
+	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
+	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
+
+	return 0;
+}
+
+static int
+ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
+				   union devlink_param_value *val,
+				   struct netlink_ext_ack *extack)
+{
+	if (val->vu8 & ICE_ITR_GRAN_S) {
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
@@ -1683,6 +1730,16 @@ static const struct devlink_param ice_dvl_sched_params[] = {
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
@@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
 	if (status)
 		goto unregister_msix_params;
 
+	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
+				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
+	if (status)
+		goto unregister_sched_params;
+
 	value.vu32 = pf->msix.max;
 	devl_param_driverinit_value_set(devlink,
 					DEVLINK_PARAM_GENERIC_ID_MSIX_VEC_PER_PF_MAX,
@@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
 
 	return 0;
 
+unregister_sched_params:
+	devl_params_unregister(devlink, ice_dvl_sched_params,
+			       ARRAY_SIZE(ice_dvl_sched_params));
 unregister_msix_params:
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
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

